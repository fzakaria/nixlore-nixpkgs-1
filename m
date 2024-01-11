From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RuntimeError: The Secret Service daemon is neither running nor activatable through D-Bus
Date: Thu, 11 Jan 2024 07:03:29 +0000
Message-ID: <280203.c1886419251@nixpkgs.nixlore.dev>
In-Reply-To: <280203@nixpkgs.nixlore.dev>
References: <280203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280203#issuecomment-1886419251
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvm was missing keyring demon, added kwallet and it works now, sorry for the nuisance
