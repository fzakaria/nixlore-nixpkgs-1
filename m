From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textidote: init at 0.8.3
Date: Sun, 23 Jun 2024 00:51:54 +0000
Message-ID: <321054.rc1649826003@nixpkgs.nixlore.dev>
In-Reply-To: <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
References: <321054@nixpkgs.nixlore.dev> <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321054#discussion_r1649826003
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    ant
> +    jdk
> +    makeWrapper
> +    stripJavaArchivesHook
> +  ];
> +
> +  # `javac` encoding defaults to UTF-8 after Java 18
> +  # We can't use higher than Java 11 because that's the last version that supports targeting Java 6

This comment should be in the line 15.
