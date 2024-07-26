From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegastrike: init at 0.8.0
Date: Fri, 26 Jul 2024 13:24:33 +0000
Message-ID: <285802.rc1693058561@nixpkgs.nixlore.dev>
In-Reply-To: <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
References: <285802@nixpkgs.nixlore.dev> <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285802#discussion_r1693058561
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vegastrike-utcs-data/package.nix b/pkgs/by-name/ve/vegastrike-utcs-data/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Vega Strike - Upon The Coldest Sea - Assets";
> +    homepage = "https://www.vega-strike.org";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ TheBrainScrambler ];
> +    platforms = platforms.linux;
> +    hydraPlatforms = [ ];

```suggestion
```
