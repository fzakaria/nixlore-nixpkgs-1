From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.simplekv: fix dependencies
Date: Tue, 11 Mar 2025 12:44:47 +0000
Message-ID: <388796.rc1989184217@nixpkgs.nixlore.dev>
In-Reply-To: <388796.rc1988801614@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev> <388796.rc1988801614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796#discussion_r1989184217
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
> @@ -1,4 +1,9 @@
>  {
> +  azure-storage-blob,
> +  boto3,
> +  google-cloud-storage,
> +  pymongo,
> +  redis,

I honestly don't care enough to continue the discussion. I'll apply this and move on. :)
