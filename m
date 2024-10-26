From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zincsearch: 0.4.10 -> 0.4.10-unstable-2024-10-25, unbreak
Date: Sat, 26 Oct 2024 08:29:43 +0000
Message-ID: <351371.rc1817715579@nixpkgs.nixlore.dev>
In-Reply-To: <351371.patch.158b42e37f7b@nixpkgs.nixlore.dev>
References: <351371@nixpkgs.nixlore.dev> <351371.patch.158b42e37f7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351371#discussion_r1817715579
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zincsearch/default.nix b/pkgs/servers/search/zincsearch/default.nix
> @@ -57,6 +58,5 @@ buildGoModule rec {
>      maintainers = with maintainers; [ dit7ya ];
>      # Doesn't build with Go version later v1.21 (which is EOL).
>      # Upstream issue: https://github.com/zincsearch/zincsearch/issues/975

Seems like the comment is no longer necessary or am I missing something, @katexochen?
```suggestion
```
