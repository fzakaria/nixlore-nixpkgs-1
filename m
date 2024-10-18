From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.bugzilla: misc refactoring
Date: Fri, 18 Oct 2024 01:18:03 +0000
Message-ID: <349141.c2421029359@nixpkgs.nixlore.dev>
In-Reply-To: <349141@nixpkgs.nixlore.dev>
References: <349141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349141#issuecomment-2421029359
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, is there a reason we are changing this? I don't think it's a bad change, its just not a very useful change imo. Having to type an extra python- prefix to a package already part of a python3Packages namespace seems a little repetitive at best (I am aware other packages do this)
