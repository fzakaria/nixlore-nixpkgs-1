From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman: blueman-manager fails to activate via D-BUS
Date: Wed, 07 Aug 2024 20:29:35 +0000
Message-ID: <315173.c2274293842@nixpkgs.nixlore.dev>
In-Reply-To: <315173@nixpkgs.nixlore.dev>
References: <315173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315173#issuecomment-2274293842
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Killing the `..blueman-manager-wrapped-wrapped` process seems to have resolved it. I guess something got wedged?
