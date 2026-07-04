From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2025.3.3
Date: Sat, 04 Jul 2026 10:41:13 +0000
Message-ID: <390806.rc3523004890@nixpkgs.nixlore.dev>
In-Reply-To: <390806.patch.93c20f3930a1@nixpkgs.nixlore.dev>
References: <390806@nixpkgs.nixlore.dev> <390806.patch.93c20f3930a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390806#discussion_r3523004890
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcetrail/java.nix b/pkgs/by-name/so/sourcetrail/java.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "sourcetrail-java-indexer";
> +  version = sourcetrail.version;
> +
> +  src = sourcetrail.src;
> +
> +  sourceRoot = "${src.name}/java_indexer";
> +
> +  mvnHash = "sha256-7yUB/e+Na4bC/gIPZAqysa2QPxfsHNR6rqS5z+HmLDI";

Probably this mvnHash will need to be updated after the recent maven update.
