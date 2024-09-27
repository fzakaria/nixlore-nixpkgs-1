From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefly III: fails while upgrading the system in firefly-iii-maintenance.sh
Date: Fri, 27 Sep 2024 07:25:06 +0000
Message-ID: <344821.c2378590595@nixpkgs.nixlore.dev>
In-Reply-To: <344821@nixpkgs.nixlore.dev>
References: <344821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344821#issuecomment-2378590595
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan cache:clear` is supposed to do that. In fact, if you run the command, `config.php` should disappear. I do not know why it sometimes fails. If we get another bug report on this same issue sometime again, I'll make the change.

Also, were you upgrading to 6.1.19 from something like 6.1.15? I remember I moved the cache clear command to the very top around that time.
