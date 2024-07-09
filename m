From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 04:14:34 +0000
Message-ID: <325495.rc1669660829@nixpkgs.nixlore.dev>
In-Reply-To: <325495.rc1669625589@nixpkgs.nixlore.dev>
References: <325495@nixpkgs.nixlore.dev> <325495.rc1669625589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325495#discussion_r1669660829
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    extra-cmake-modules
> +    jdk17
> +    stripJavaArchivesHook

i think [this comment](https://github.com/NixOS/nixpkgs/pull/325495#discussion_r1669626820) somehow related to `kdePackages.wrapQtApspsHook`
if so - i've already answered, else - explain it to me pls. :D
