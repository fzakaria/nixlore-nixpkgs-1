From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: add support for `aws-lc`
Date: Wed, 07 May 2025 11:38:41 +0000
Message-ID: <404877.rc2077432850@nixpkgs.nixlore.dev>
In-Reply-To: <404877.rc2077201619@nixpkgs.nixlore.dev>
References: <404877@nixpkgs.nixlore.dev> <404877.rc2077201619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404877#discussion_r2077432850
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

Excellent, thanks! My PRs get stuck quite often waiting for reviewers and HAProxy is quite dear to me, so two good reasons to get to it right away. :)
