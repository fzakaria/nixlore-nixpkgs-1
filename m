From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-sync-server: init at 2.1.66
Date: Tue, 17 Oct 2023 08:15:57 +0000
Message-ID: <261166.rc1361707446@nixpkgs.nixlore.dev>
In-Reply-To: <261166.rc1360985054@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev> <261166.rc1360985054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166#discussion_r1361707446
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "Standalone official anki sync server";
> +    homepage = "https://apps.ankiweb.net";
> +    license = with licenses; [ agpl3Plus ];
> +    maintainers = with maintainers; [ martinetd ];
> +  };

Builders setting platforms (and meta attributes in general) is news to me. I guess I'll have to go look through them all now :sweat_smile:
