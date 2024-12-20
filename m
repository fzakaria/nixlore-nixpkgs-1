From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textidote: init at 0.8.3
Date: Fri, 20 Dec 2024 23:05:04 +0000
Message-ID: <321054.rc1894486822@nixpkgs.nixlore.dev>
In-Reply-To: <321054.rc1836631795@nixpkgs.nixlore.dev>
References: <321054@nixpkgs.nixlore.dev> <321054.rc1836631795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321054#discussion_r1894486822
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  src = populated-src;
> +
> +  nativeBuildInputs = [
> +    ant
> +    jdk
> +    makeWrapper
> +    stripJavaArchivesHook
> +  ];

Sorry for the delay, I think this should be good!
