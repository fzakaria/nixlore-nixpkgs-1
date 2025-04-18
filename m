From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: S3: Rename autocreate (a no-op) to verify_bucket_exists
Date: Fri, 18 Apr 2025 05:22:58 +0000
Message-ID: <399629.rc2050069011@nixpkgs.nixlore.dev>
In-Reply-To: <399629.patch.08e859c8e01f@nixpkgs.nixlore.dev>
References: <399629@nixpkgs.nixlore.dev> <399629.patch.08e859c8e01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399629#discussion_r2050069011
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -654,7 +658,7 @@ in
>                The name of the S3 bucket.
>              '';
>            };
> -          autocreate = mkOption {
> +          verify_bucket_exists = mkOption {
>              type = types.bool;
>              description = ''
>                Create the objectstore if it does not exist.

```suggestion
              Create the objectstore bucket if it does not exist.
```
