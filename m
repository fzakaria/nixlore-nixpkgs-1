From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spell checking broken in Tuba 0.6.3
Date: Mon, 11 Mar 2024 15:59:29 +0000
Message-ID: <295026.c1988788090@nixpkgs.nixlore.dev>
In-Reply-To: <295026@nixpkgs.nixlore.dev>
References: <295026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295026#issuecomment-1988788090
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce, will take a closer look

Edit: seems to be libspelling's problem, waiting for @chuangzhu. The update to 0.2.1 doesn't help.
