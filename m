From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-vec: init at v0.1.1
Date: Sun, 04 Aug 2024 06:57:55 +0000
Message-ID: <332082.rc1703086220@nixpkgs.nixlore.dev>
In-Reply-To: <332082.patch.8e384f217d89@nixpkgs.nixlore.dev>
References: <332082@nixpkgs.nixlore.dev> <332082.patch.8e384f217d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332082#discussion_r1703086220
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite-vec/package.nix b/pkgs/by-name/sq/sqlite-vec/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "vector search SQLite extension that runs anywhere";
> +    homepage = "https://github.com/asg017/sqlite-vec";
> +    changelog = "https://github.com/asg017/sqlite-vec/releases/tag/v${finalAttrs.version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ anmonteiro ];

Nested `with` is frowned upon.
