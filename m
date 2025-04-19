From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: make overridable
Date: Sat, 19 Apr 2025 14:06:33 +0000
Message-ID: <399999.rc2051490368@nixpkgs.nixlore.dev>
In-Reply-To: <399999.rc2051472033@nixpkgs.nixlore.dev>
References: <399999@nixpkgs.nixlore.dev> <399999.rc2051472033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399999#discussion_r2051490368
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -69,7 +69,7 @@ let
>    });
>  
>  in

If you're talking about the attributes in the `let` block, I'd like to keep them there, inherit them in the final derivation, and reference them with `finalAttrs`, I think it's more readable. I prefer not declaring those in the main derivation. If I missed your point, can you please clarify it?
