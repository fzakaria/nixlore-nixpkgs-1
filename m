From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: handle `*Phases` variables `__structuredAttrs`-agnostically
Date: Fri, 06 Sep 2024 21:20:01 +0000
Message-ID: <339117.rc1747730664@nixpkgs.nixlore.dev>
In-Reply-To: <339117.patch.054c5f0e106d@nixpkgs.nixlore.dev>
References: <339117@nixpkgs.nixlore.dev> <339117.patch.054c5f0e106d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339117#discussion_r1747730664
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-forked/setup-hook.sh b/pkgs/development/python-modules/pytest-forked/setup-hook.sh
> @@ -16,10 +16,17 @@ pytestForkedHook() {
>  # until we have dependency mechanism in generic builder, we need to use this ugly hack.
>  
>  if [ -z "${dontUsePytestForked-}" ] && [ -z "${dontUsePytestCheck-}" ]; then

I'm scared of this hook. Going to test this one.
