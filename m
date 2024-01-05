From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add package s3scanner
Date: Fri, 05 Jan 2024 06:11:04 +0000
Message-ID: <278854.rc1442525370@nixpkgs.nixlore.dev>
In-Reply-To: <278854.r1805392664@nixpkgs.nixlore.dev>
References: <278854@nixpkgs.nixlore.dev> <278854.r1805392664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278854#discussion_r1442525370
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/s3scanner/default.nix b/pkgs/tools/security/s3scanner/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Scan for misconfigured S3 buckets across S3-compatible APIs";
> +    homepage = "https://github.com/sa7mon/s3scanner";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lavafroth ];

```suggestion
    maintainers = with maintainers; [ lavafroth ];
    mainProgram = "s3scanner";
```
