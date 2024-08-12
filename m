From: "atbarry" <atbarry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: airshipper not launching
Date: Mon, 12 Aug 2024 14:27:21 +0000
Message-ID: <325248.c2284137107@nixpkgs.nixlore.dev>
In-Reply-To: <325248@nixpkgs.nixlore.dev>
References: <325248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325248#issuecomment-2284137107
X-GitHub-Login: atbarry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be an [upstream issue](https://gitlab.com/veloren/airshipper/-/issues/64) where the gui fails to start
A workaround is `airshipper run` which skips the gui and just loads the game
