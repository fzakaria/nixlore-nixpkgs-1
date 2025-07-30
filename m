From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Wed, 30 Jul 2025 21:27:28 +0000
Message-ID: <398562.rc2243897651@nixpkgs.nixlore.dev>
In-Reply-To: <398562.patch.1bb0ea9c9eb9@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.patch.1bb0ea9c9eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2243897651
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

If you could add here `pydantic` however, I did not notice an issue during the build using `nixpkgs-review`, so I'm a bit surprised the issue only shows up when trying a manual import in a Python REPL.
