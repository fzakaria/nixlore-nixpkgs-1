From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: add support for `aws-lc`
Date: Wed, 07 May 2025 09:18:45 +0000
Message-ID: <404877.rc2077201619@nixpkgs.nixlore.dev>
In-Reply-To: <404877.patch.16b5e60e13eb@nixpkgs.nixlore.dev>
References: <404877@nixpkgs.nixlore.dev> <404877.patch.16b5e60e13eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404877#discussion_r2077201619
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
> @@ -18,14 +19,20 @@
>  }:
>  
>  assert lib.assertOneOf "sslLibrary" sslLibrary [
> +  "aws-lc"

Perhaps it would be best if you could either add it to the bottom or the list or sort the entire array alphabetically
No preference which of those.
