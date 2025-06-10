From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: accept `nix` directly
Date: Tue, 10 Jun 2025 23:03:33 +0000
Message-ID: <415662.rc2138899941@nixpkgs.nixlore.dev>
In-Reply-To: <415662.rc2138628699@nixpkgs.nixlore.dev>
References: <415662@nixpkgs.nixlore.dev> <415662.rc2138628699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415662#discussion_r2138899941
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -262,7 +258,7 @@ let
>      };
>  
>  in
> -{
> +lib.recurseIntoAttrs {

Yeah, I think I was excessively hopeful here. I have reverted this chunk.
