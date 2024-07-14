From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 14 Jul 2024 11:23:18 +0000
Message-ID: <326677.rc1677113023@nixpkgs.nixlore.dev>
In-Reply-To: <326677@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1677113023
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/j2/j2me/package.nix b/pkgs/by-name/j2/j2me/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    ant
> +    jdk
> +    stripJavaArchivesHook
> +  ];
> +
> +  buildInputs = [ SDL2 freeimage ];

I've commented on that issue, but just to repeat: freeimage is unmaintainable in a secure way. Upstream projects need to be told to stop depending on it.
