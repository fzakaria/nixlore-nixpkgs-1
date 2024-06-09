From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/renovate: init
Date: Sun, 09 Jun 2024 11:55:48 +0000
Message-ID: <318384.rc1632251010@nixpkgs.nixlore.dev>
In-Reply-To: <318384.rc1632146591@nixpkgs.nixlore.dev>
References: <318384@nixpkgs.nixlore.dev> <318384.rc1632146591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318384#discussion_r1632251010
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -800,6 +800,7 @@ in {
>    redis = handleTest ./redis.nix {};
>    redlib = handleTest ./redlib.nix {};
>    redmine = handleTest ./redmine.nix {};
> +  renovate = handleTest ./renovate.nix {};

done!
