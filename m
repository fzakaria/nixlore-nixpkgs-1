From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Tue, 28 Jan 2025 18:15:57 +0000
Message-ID: <368980.rc1932653436@nixpkgs.nixlore.dev>
In-Reply-To: <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1932653436
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  doCheck = false; # Tests make an api call, which always fails in the sandbox.
> +
> +  vendorHash = "sha256-vmA3jvxOLRYj5BmvWMhSEnCTEoe8BLm8lpm2kruIEv4=";
> +
> +  meta = {
> +    description = "CLI tool for managing mods for the game Satisfactory ";

```suggestion
    description = "CLI tool for managing Satisfactory mods";
```
(or at least remove the space at the end)

LGTM otherwise.
