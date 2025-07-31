From: "Siegema" <Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Thu, 31 Jul 2025 02:03:39 +0000
Message-ID: <398562.rc2244185676@nixpkgs.nixlore.dev>
In-Reply-To: <398562.rc2243897651@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.rc2243897651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2244185676
X-GitHub-Login: Siegema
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

yea that's strange but I added it now. Wanna retry
