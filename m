From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Fri, 07 Jun 2024 17:42:09 +0000
Message-ID: <309642.c2155262313@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2155262313
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing this.
I made the changes. now both of the apps get built. 👍 
running tractor I get this error: 
```
❯ ./result/bin/tractor start

        Please compile the "tractor.gschema.xml" file.
        In GNU/Linux you can copy it from
        "/nix/store/y4fqc4wbn5ycma7pj6qk835dyg7gkzsb-tractor-4.5.1/lib/python3.11/site-packages/tractor"
        to "/nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0/share/gsettings-schemas/gsettings-desktop-schemas-46.0/glib-2.0/schemas" and run:
        "sudo glib-compile-schemas /nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0/share/gsettings-schemas/gsettings-desktop-schemas-46.0/glib-2.0/schemas"
```
running carburetor I get this: 
```
❯ ./result-2/bin/carburetor
(process:334322): GLib-GIO-ERROR **: 21:10:44.934: Settings schema 'org.tractor' is not installed
fish: Job 1, './result-2/bin/carburetor' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
