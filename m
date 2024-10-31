From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] d2vm: init at 0.2.0; sparsecat: init at 1.0.1
Date: Thu, 31 Oct 2024 13:25:30 +0000
Message-ID: <318861.rc1824451470@nixpkgs.nixlore.dev>
In-Reply-To: <318861.patch.32bce9b7326f@nixpkgs.nixlore.dev>
References: <318861@nixpkgs.nixlore.dev> <318861.patch.32bce9b7326f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318861#discussion_r1824451470
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparsecat/package.nix b/pkgs/by-name/sp/sparsecat/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-vxLqSmM6iSbWNlu0jz7CR9mqf9MMq3qAt26tOWwQRSc=";
> +
> +  subPackages = [ "cmd/sparsecat" ];
> +
> +  meta = {
> +    description = "CLI tool that reduces bandwidth usage when transmitting sparse files.";

```suggestion
    description = "CLI tool that reduces bandwidth usage when transmitting sparse files";
```
