From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 16:25:58 +0000
Message-ID: <417916.rc2160396708@nixpkgs.nixlore.dev>
In-Reply-To: <417916.rc2160394627@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.rc2160394627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160396708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -31,10 +31,10 @@ let
> [...]
> -          labels: [
> -            "10.rebuild-darwin: 1-10",
> -            "10.rebuild-linux: 1-10"
> -          ],
> +          labels: {
> +            "10.rebuild-darwin: 1-10": true,
> +            "10.rebuild-linux: 1-10": true
> +          },

I thought about that while fixing it up, but then decided against it.. because the example was already not complete before: For the 1-10 labels, there should have been a "1" label as well. Also, I technically can't add valid comments in the JSON part here :)
