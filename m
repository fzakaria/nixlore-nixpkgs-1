From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Mon, 07 Oct 2024 20:01:12 +0000
Message-ID: <347160.c2397781077@nixpkgs.nixlore.dev>
In-Reply-To: <347160@nixpkgs.nixlore.dev>
References: <347160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347160#issuecomment-2397781077
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are you by chance running classic nixfmt instead of nixfmt-rfc-style?

When running nixfmt-classic its happy (as you say), running rfc-style, it returns
 
```
[shawn@pointalpha:~/dev/nixpkgs]$ nixfmt -c pkgs/by-name/bi/bisq/package.nix  
pkgs/by-name/bi/bisq/package.nix: not formatted
```

as the checking action

you might want to either use `nix develop` or `nix shell` to auto pick the right tool in the nixpkgs root dir to enable a dev shell with all needed tools (that includes nixfmt-rfc-style).
