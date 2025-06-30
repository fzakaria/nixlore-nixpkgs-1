From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stream: init at 0.2.0
Date: Mon, 30 Jun 2025 10:32:28 +0000
Message-ID: <405556.rc2174758107@nixpkgs.nixlore.dev>
In-Reply-To: <405556.patch.446617549c0a@nixpkgs.nixlore.dev>
References: <405556@nixpkgs.nixlore.dev> <405556.patch.446617549c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405556#discussion_r2174758107
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Gateway to send UDP, RTMP, SRT or RIST streams to Galène videoconference server";
> +    homepage = "https://github.com/erdnaxe/galene-stream";
> +    changelog = "https://github.com/erdnaxe/galene-stream/releases/tag/${src.tag}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Maybe add galene maintainers also?
