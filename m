From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Wed, 17 Jul 2024 20:21:17 +0000
Message-ID: <318285.c2234204053@nixpkgs.nixlore.dev>
In-Reply-To: <318285@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#issuecomment-2234204053
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> right now you have a number of commits:
> 
>     1. nixos/zabbixWeb: add nginx
> 
>     2. nixos/zabbixWeb: format
> 
>     3. zabbix: add version 6.4
> 
>     4. zabbix: 6.4.1 -> 6.4.15
> 
>     5. Update nixos/modules/services/web-apps/zabbix.nix
> 
>     6. nixos/zabbixWeb: move to proper nginx/httpd subconfig
> 
> 
> i would like to see you:
> 
>     * drop commit 2
> 
>     * squash commit 3 and 4, reorder commits so this is the first commit
> 
>     * squash commits 1, 5, and 6
> 
>     * if you want at this point reapply formatting
> 
> 
> please let me know if you need a hand with anything - thanks 🙇‍♂️

done 👍
