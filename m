From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 16:26:17 +0000
Message-ID: <316647.rc1624743397@nixpkgs.nixlore.dev>
In-Reply-To: <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624743397
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    license = with lib.licenses; [ bsd2 ];
> +    # TODO Protege is able to run on Darwin as well, but I (@nessdoor) had no
> +    #      way of testing it nor any experience in packaging Darwin apps, so I
> +    #      will leave the task to someone who has the right tools and knowledge.
> +    platforms = lib.platforms.linux;
> +    mainProgram = "protege";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource binaryBytecode ];
> +  };

What is the reason to define this outside?
