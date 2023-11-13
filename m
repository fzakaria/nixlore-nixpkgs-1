From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Mon, 13 Nov 2023 14:51:01 +0000
Message-ID: <266270.c1808309800@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1808309800
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to find a NixOS test for:

- *matrix-sliding-sync*: @emilylange @yayayayaka 
- *mautrix-facebook*: @kevincox 
- *zabbix-(proxy|server)*: @mmahut 
- *onlyoffice*: @nh2 @GTrunSec 
- *hydron*: @Madouura 

Please review those changes (don't review the whole PR) or your module may be slightly broken in an unexpected way.
