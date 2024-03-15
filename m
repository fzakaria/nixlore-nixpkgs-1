From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.32.2 -> 0.33.0
Date: Fri, 15 Mar 2024 19:20:43 +0000
Message-ID: <295539.c2000310480@nixpkgs.nixlore.dev>
In-Reply-To: <295539@nixpkgs.nixlore.dev>
References: <295539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295539#issuecomment-2000310480
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> +    tests = lib.mkIf stdenv.isLinux {
> ```

I was made aware that this should actually be `lib.optionalAttrs`
