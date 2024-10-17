From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpstat: init at 0.6
Date: Thu, 17 Oct 2024 04:16:10 +0000
Message-ID: <349196.rc1804078469@nixpkgs.nixlore.dev>
In-Reply-To: <349196.patch.67147392357b@nixpkgs.nixlore.dev>
References: <349196@nixpkgs.nixlore.dev> <349196.patch.67147392357b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349196#discussion_r1804078469
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpstat/package.nix b/pkgs/by-name/nt/ntpstat/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    make prefix=$out install
> +  '';
> +
> +  meta = {
> +    description = "Print NTP status";

```suggestion
    description = "Print the ntpd or chronyd synchronisation status";
```
