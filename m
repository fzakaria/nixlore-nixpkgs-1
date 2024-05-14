From: "guillaumematheron" <guillaumematheron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jailer: init at 16.1.4
Date: Tue, 14 May 2024 13:56:41 +0000
Message-ID: <311371.rc1600092189@nixpkgs.nixlore.dev>
In-Reply-To: <311371.rc1600023923@nixpkgs.nixlore.dev>
References: <311371@nixpkgs.nixlore.dev> <311371.rc1600023923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311371#discussion_r1600092189
X-GitHub-Login: guillaumematheron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
> @@ -0,0 +1,83 @@
> +{
> +  copyDesktopItems,

Done, I put lib first, then alphabetical order
