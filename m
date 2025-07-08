From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] teleport_17: 17.5.3 -> 17.5.4; teleport_16: 16.5.11 -> 16.5.13
Date: Tue, 08 Jul 2025 13:46:32 +0000
Message-ID: <423289.rc2192584330@nixpkgs.nixlore.dev>
In-Reply-To: <423289.patch.cfe8744d7986@nixpkgs.nixlore.dev>
References: <423289@nixpkgs.nixlore.dev> <423289.patch.cfe8744d7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423289#discussion_r2192584330
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teleport_16/package.nix b/pkgs/by-name/te/teleport_16/package.nix
> @@ -2,9 +2,9 @@
> [...]
> -  version = "16.5.11";
> -  hash = "sha256-uLis1oRTr5J2bKaJtnVAIQ0ixYT8BYLo4jQPcdFp82s=";
> -  vendorHash = "sha256-OcVHckqxpTVz6Gaemt3+9WxBQc5D5QBxb3IMGOMq4LI=";
> -  pnpmHash = "sha256-JQca2eFxcKJDHIaheJBg93ivZU95UWMRgbcK7QE4R10=";
> +  version = "16.5.13";
> +  hash = "sha256-X9Ujgvp+2dFCoku0tjGW4W05X8QrnExFE+H1kMhf91A=";
> +  vendorHash = "sha256-0+7xbIONnZs7dPpfpHPmep+k4XxQE8TS/eKz4F5a3V0=";
> +  pnpmHash = "sha256-waBzmNs20wbuoBDObVFnJjEYs3NJ/bzQksVz7ltMD7M=";

```suggestion
  pnpmHash = "sha256-IISTLreZSBrF1VDmXSDK6EFpn0o9sOxQDgDmwFNocRA=";
```

(per https://github.com/JuliusFreudenberger/nixpkgs-review-gha/actions/runs/16126229708/job/45503671368#step:6:1871)
