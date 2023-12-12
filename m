From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add `databaseDir` option
Date: Tue, 12 Dec 2023 04:12:28 +0000
Message-ID: <273693.c1851270256@nixpkgs.nixlore.dev>
In-Reply-To: <273693@nixpkgs.nixlore.dev>
References: <273693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273693#issuecomment-1851270256
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, your changes LGTM, just thinking we should have a conversation of if dataDir is needed anymore, part of the reason I kept it was because the naming worked with the `--data` argument to run syncthing
