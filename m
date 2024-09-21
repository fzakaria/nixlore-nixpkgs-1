From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.psysh: fix hashes
Date: Sat, 21 Sep 2024 10:17:16 +0000
Message-ID: <343363.c2365133431@nixpkgs.nixlore.dev>
In-Reply-To: <343363@nixpkgs.nixlore.dev>
References: <343363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343363#issuecomment-2365133431
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that `composer.lock` has changed we can probably rule out a general purity issue for now.
Can somebody investigate the differences here, though?
