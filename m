From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Wed, 08 Jan 2025 17:56:41 +0000
Message-ID: <365690.rc1907582388@nixpkgs.nixlore.dev>
In-Reply-To: <365690.patch.9a02ca1c76e6@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev> <365690.patch.9a02ca1c76e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690#discussion_r1907582388
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/${mainProgram}";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A tool to simulate Amazon EC2 instance metadata";

```suggestion
    description = "Tool to simulate Amazon EC2 instance metadata";
```
