From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: move multiline hook into a function
Date: Sun, 17 Mar 2024 15:48:07 +0000
Message-ID: <295099.rc1527544914@nixpkgs.nixlore.dev>
In-Reply-To: <295099.rc1520381062@nixpkgs.nixlore.dev>
References: <295099@nixpkgs.nixlore.dev> <295099.rc1520381062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295099#discussion_r1527544914
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -99,11 +108,4 @@ autoPatchelf() {
>  #
>  # shellcheck disable=SC2016
>  # (Expressions don't expand in single quotes, use double quotes for that.)

Good catch!
