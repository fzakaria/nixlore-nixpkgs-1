From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit-project: init at 16.1.1
Date: Sun, 10 Mar 2024 14:26:46 +0000
Message-ID: <282756.rc1518866867@nixpkgs.nixlore.dev>
In-Reply-To: <282756.rc1461301426@nixpkgs.nixlore.dev>
References: <282756@nixpkgs.nixlore.dev> <282756.rc1461301426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282756#discussion_r1518866867
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ wxGTK31 ];
> +
> +  meta = with lib; {
> +    description = "An open-source collection of tools for doing computation in game theory";
> +    homepage = "http://www.gambit-project.org";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ t4ccer ];
> +    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;

Why not? The website does not mention other Unix-likes as unsupported.
You even included Darwin despite the error on Ofborg...
