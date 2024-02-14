From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: Import error when running manage.py
Date: Wed, 14 Feb 2024 10:12:02 +0000
Message-ID: <287956.c1943448064@nixpkgs.nixlore.dev>
In-Reply-To: <287956@nixpkgs.nixlore.dev>
References: <287956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287956#issuecomment-1943448064
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 you can't have a package depend on the module.

This is the way it's done for all Django service in NixOS (paperless, photoprism, etc...).
