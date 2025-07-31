From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Thu, 31 Jul 2025 12:40:11 +0000
Message-ID: <398562.rc2245272331@nixpkgs.nixlore.dev>
In-Reply-To: <398562.rc2243897651@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.rc2243897651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2245272331
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    postgrest-py
> +    realtime
> +    gotrue
> +    httpx
> +    storage3
> +    supafunc

I believe you need to also nixfmt some of the files a PR check is failing right now, and I'll retry it in the day and let you know, it should be fixed with the change

This file is failing the format check at the moment : `pkgs/development/python-modules/supabase/default.nix`
