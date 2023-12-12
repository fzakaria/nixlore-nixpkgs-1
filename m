From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add `databaseDir` option
Date: Tue, 12 Dec 2023 04:11:52 +0000
Message-ID: <273693.c1851269812@nixpkgs.nixlore.dev>
In-Reply-To: <273693@nixpkgs.nixlore.dev>
References: <273693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273693#issuecomment-1851269812
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sets the home directory for the syncthing user. It is also used to construct the default value of `configDir`.

This is only if the user is the default though, right now it only has a use to set the default value for the configDir and the default user's path. I don't think it's needed with these changes (or was needed, prior to #264753)
