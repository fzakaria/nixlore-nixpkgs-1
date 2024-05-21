From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-sync-client: init at 1.7.0
Date: Tue, 21 May 2024 07:33:31 +0000
Message-ID: <312588.rc1607788456@nixpkgs.nixlore.dev>
In-Reply-To: <312588.patch.34235a8659a9@nixpkgs.nixlore.dev>
References: <312588@nixpkgs.nixlore.dev> <312588.patch.34235a8659a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312588#discussion_r1607788456
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-sync-client/package.nix b/pkgs/by-name/fi/firefox-sync-client/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-CNTTlBYJlQ4z6VXgi/mZpwxIAVOxJUnIL9flyvEzmXg=";
> +  };
> +
> +  vendorHash = "sha256-Gb+4fxMBgvPB9Ki7zIwscY9l2kJ+tuE1Mc3W08YTfk8=";
> +
> +  meta = with lib; {
> +    description = "A commandline-utility to list/view/edit/delete entries in a firefox-sync account.";

```suggestion
    description = "Command-line utility to list/view/edit/delete entries in a firefox-sync account";
```
