From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2: shellcheck fixes
Date: Sat, 28 Sep 2024 08:06:16 +0000
Message-ID: <340489.c2380559636@nixpkgs.nixlore.dev>
In-Reply-To: <340489@nixpkgs.nixlore.dev>
References: <340489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340489#issuecomment-2380559636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ec2-nixops` has failed twice on ofborg, but succeeds for me locally. Any ideas?
> 
> https://logs.ofborg.org/?key=nixos/nixpkgs.340489&attempt_id=708d5437-709b-43b5-9e41-f3c56c38bceb
> 
> @ofborg test ec2-nixops

I believe this plugin was also recently removed: https://github.com/NixOS/nixpkgs/pull/343727
