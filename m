From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: should `system.autoUpgrade` still exist?
Date: Mon, 23 Sep 2024 17:08:06 +0000
Message-ID: <343996.c2368877437@nixpkgs.nixlore.dev>
In-Reply-To: <343996@nixpkgs.nixlore.dev>
References: <343996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343996#issuecomment-2368877437
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are also other concerning cases, such as a system that has both auto upgrade and auto gc enabled, imagine having an update bump and then a gc soon after..

Auto gc doesn't delete older generations by default. Someone would have to add `nix.gc.options = "--delete-old";` to their config for this to be a problem
