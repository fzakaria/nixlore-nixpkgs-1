From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-vackup: init at 0-unstable-2024-11-01
Date: Wed, 26 Feb 2025 21:24:03 +0000
Message-ID: <385023.r2645970520@nixpkgs.nixlore.dev>
In-Reply-To: <385023@nixpkgs.nixlore.dev>
References: <385023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385023#pullrequestreview-2645970520
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the script contains a hardcoded reference to `/bin/bash` that should be patched:

https://github.com/BretFisher/docker-vackup/blob/2a8a73136302af0bebeb7f210fc14be868ab2958/vackup#L16C5-L16C14
