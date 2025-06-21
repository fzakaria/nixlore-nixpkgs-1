From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Sat, 21 Jun 2025 10:29:31 +0000
Message-ID: <418219.rc2160000673@nixpkgs.nixlore.dev>
In-Reply-To: <418219.rc2159996432@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev> <418219.rc2159996432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#discussion_r2160000673
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podget/package.nix b/pkgs/by-name/po/podget/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Podcast aggregator optimized for running as a scheduled job (i.e. cron) on Linux";
> +    homepage = "https://github.com/dvehrs/podget";
> +    changelog = "https://github.com/dvehrs/podget/blob/dev/Changelog";
> +    license = licenses.gpl3;

If you are refering to license Only
-> https://github.com/dvehrs/podget/blob/dev/COPYING
