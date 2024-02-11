From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: Import error when running manage.py
Date: Sun, 11 Feb 2024 10:35:20 +0000
Message-ID: <287956.c1937541121@nixpkgs.nixlore.dev>
In-Reply-To: <287956@nixpkgs.nixlore.dev>
References: <287956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287956#issuecomment-1937541121
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not use `manage.py` but the wrapper that is installed by the module at `/var/lib/tandoor-recipes/tandoor-recipes-manage`.
