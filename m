From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandboxfs: remove
Date: Thu, 20 Jun 2024 14:21:30 +0000
Message-ID: <317681.rc1647670330@nixpkgs.nixlore.dev>
In-Reply-To: <317681@nixpkgs.nixlore.dev>
References: <317681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317681#discussion_r1647670330
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -48,6 +48,8 @@
>    for information on working around `output '...' is not allowed to refer to
>    the following paths` errors caused by this change.
>  
> +- `sandboxfs` was removed due to being unmaintaned. Consider using linux namespaces for sandboxing instead.

No need to add this?
