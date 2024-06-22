From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.14.0 -> 20.15.0
Date: Sat, 22 Jun 2024 12:51:41 +0000
Message-ID: <321292.rc1649694336@nixpkgs.nixlore.dev>
In-Reply-To: <321292.rc1649640461@nixpkgs.nixlore.dev>
References: <321292@nixpkgs.nixlore.dev> <321292.rc1649640461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321292#discussion_r1649694336
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -19,5 +19,9 @@ buildNodejs {
>        url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
>        hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
>      })
> +    (fetchpatch2 {

> Once the commit is backported upstream, the patch won't apply

That's a very good example of a comment that should be included in there.
