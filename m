From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Mon, 13 Nov 2023 14:56:29 +0000
Message-ID: <266270.c1808319870@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1808319870
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was not able to find a NixOS test for:
> 
>     * _matrix-sliding-sync_: @emilylange @yayayayaka
> 
>     * _mautrix-facebook_: @kevincox
> 
>     * _zabbix-(proxy|server)_: @mmahut
> 
>     * _onlyoffice_: @nh2 @GTrunSec
> 
>     * _hydron_: @Madouura
> 
> 
> Please review those changes (don't review the whole PR) or your module may be slightly broken in an unexpected way.

``hydron`` looks like it should be okay, I can't think of any reason off the top of my head this would break it.
