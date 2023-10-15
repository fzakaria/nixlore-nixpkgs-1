From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] google-cloud-bigtable-tool: init at 0.12.0
Date: Sun, 15 Oct 2023 20:36:18 +0000
Message-ID: <261259.rc1359946093@nixpkgs.nixlore.dev>
In-Reply-To: <261259.patch.3b2f4e99db6a@nixpkgs.nixlore.dev>
References: <261259@nixpkgs.nixlore.dev> <261259.patch.3b2f4e99db6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261259#discussion_r1359946093
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix b/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "googleapis";
> +    repo = "cloud-bigtable-cbt-cli";
> +    rev = "v.${version}";
> +    hash = "sha256-N5nbWMj7kLIdRiwBUWFz4Rat88Wx01i3hceMxAvSjaA=";
> +  };
> +
> +  subPackages = [ "." ];
> +

```suggestion
```
You don't need this, the package gets build either ways.
