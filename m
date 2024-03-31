From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Sun, 31 Mar 2024 04:40:52 +0000
Message-ID: <299986.rc1545541911@nixpkgs.nixlore.dev>
In-Reply-To: <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1545541911
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -10,7 +10,7 @@ let
>      expected = lib.sort lib.lessThan y;
>    };
>  
> -  /*
> +  /**

This whole comment should probably turn back into a normal comment, it's for a function that is not exposed, and used only as a local helper.
