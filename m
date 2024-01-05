From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add package s3scanner
Date: Fri, 05 Jan 2024 06:14:20 +0000
Message-ID: <278854.rc1442527004@nixpkgs.nixlore.dev>
In-Reply-To: <278854.r1805392664@nixpkgs.nixlore.dev>
References: <278854@nixpkgs.nixlore.dev> <278854.r1805392664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278854#discussion_r1442527004
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/s3scanner/default.nix b/pkgs/tools/security/s3scanner/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ldflags = [ "-s -w" ];
> +
> +  vendorHash = "sha256-3Y1izt6xLg7aNJNqIEXROxR3IGAIIeptHlnoYEcuLew=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Scan for misconfigured S3 buckets across S3-compatible APIs";

```suggestion
    description = "Scan for misconfigured S3 buckets across S3-compatible APIs";
    downloadPage = "https://github.com/sa7mon/S3Scanner/releases/tag/v${version}";
```
