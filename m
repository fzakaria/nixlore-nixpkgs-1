From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Thu, 08 May 2025 14:35:05 +0000
Message-ID: <405187.rc2079848667@nixpkgs.nixlore.dev>
In-Reply-To: <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2079848667
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,30 @@ Before adding a new package, please consider the following questions:
> [...]
> +  * Archives or rich documents commonly shared by email should be considered as potentially untrusted input, which should be considered for any package working with such files.
> +* Applications in the unix authentication stack such as PAM/DBUS-modules or SUID binaries should be considered carefully, and should have a maintained and responsible upstream.
> +* Encryption libraries should have a maintained and responsible upstream.
> +* Especially security-critical components that are part of larger packages should be unvendored (=use the nix package as dependency, instead of vendored and pinned sources)
> +* A "responsible upstream" includes various aspects, such as:
> +  * channels to disclose security concerns
> +  * being responsive to security concerns, providing fixes or workarounds
> +  * transparent public discolsure of security issues when they are found or fixed

```suggestion
  * transparent public disclosure of security issues when they are found or fixed
```
