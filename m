From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Thu, 31 Jul 2025 13:56:23 +0000
Message-ID: <398562.rc2245478805@nixpkgs.nixlore.dev>
In-Reply-To: <398562.rc2243897651@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.rc2243897651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2245478805
X-GitHub-Login: SuperSandro2000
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

the env in nixpkgs-review is not necessarily clean. If it fails in without it, it needed to be fixed.
