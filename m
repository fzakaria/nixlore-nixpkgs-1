From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ago: init at 0.0.95
Date: Fri, 08 Mar 2024 01:32:07 +0000
Message-ID: <294123.rc1517054690@nixpkgs.nixlore.dev>
In-Reply-To: <294123.patch.047166e73547@nixpkgs.nixlore.dev>
References: <294123@nixpkgs.nixlore.dev> <294123.patch.047166e73547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294123#discussion_r1517054690
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ago/default.nix b/pkgs/development/python-modules/ago/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Human Readable Time Deltas.";

```suggestion
    description = "Human Readable Time Deltas";
```
Please remove the trailing period.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
