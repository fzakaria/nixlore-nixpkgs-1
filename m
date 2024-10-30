From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {jd-gui,jd-cli}: drop
Date: Wed, 30 Oct 2024 19:32:20 +0000
Message-ID: <352422.rc1823264867@nixpkgs.nixlore.dev>
In-Reply-To: <352422.patch.3c616cd90622@nixpkgs.nixlore.dev>
References: <352422@nixpkgs.nixlore.dev> <352422.patch.3c616cd90622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352422#discussion_r1823264867
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -533,6 +533,8 @@ mapAliases {
>    jami-client-qt = jami-client; # Added 2022-11-06
>    jami-client = jami; # Added 2023-02-10
>    jami-daemon = jami.daemon; # Added 2023-02-10
> +  jd-cli = throw "jd-cli has been removed due to upstream being unmaintained since 2019. Other Java decompilers in Nixpkgs include bytecode-viewer (GUI) cfr (CLI), and procyon (CLI)."; # Added 2024-10-30
> +  jd-gui = throw "jd-gui has been removed due to upstream being unmaintained since 2019. Other Java decompilers in Nixpkgs include bytecode-viewer (GUI) cfr (CLI), and procyon (CLI)."; # Added 2024-10-30

Missing comma.
