From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexText: does not work with Inkscape
Date: Mon, 25 Dec 2023 02:23:11 +0000
Message-ID: <270509.c1868671712@nixpkgs.nixlore.dev>
In-Reply-To: <270509@nixpkgs.nixlore.dev>
References: <270509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270509#issuecomment-1868671712
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof sorry for the ping again, but I just noticed that trying to launch TexText results in a ~/.config/inkscape/extension-errors.log file with this content:
```
Extension "Export to PDF via Scribus" failed to load because a dependency was not met.
Dependency:
        type: executable
        location: path
        string: scribus

Extension "EPS Input" failed to load because a dependency was not met.
Dependency:
        type: executable
        location: path
        string: /nix/store/63wa96v23j67f1l4pfn0v81bpdsx1q02-ghostscript-with-X-10.02.1/bin/ps2pdf

Extension "Optimized PNG" failed to load because a dependency was not met.
Dependency:
        type: executable
        location: path
        string: optipng

Extension "PostScript Input" failed to load because a dependency was not met.
Dependency:
        type: executable
        location: path
        string: /nix/store/63wa96v23j67f1l4pfn0v81bpdsx1q02-ghostscript-with-X-10.02.1/bin/ps2pdf

Extension "XFIG Input" failed to load because a dependency was not met.
Dependency:
        type: executable
        location: path
        string: fig2dev

Extension "GIMP XCF" failed to load because a dependency was not met.
Dependency:
        type: executable
        location: path
        string: gimp
```
