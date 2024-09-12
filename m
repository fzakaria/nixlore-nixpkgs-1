From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: Dynamic URLs don't include `SCRIPT_NAME`
Date: Thu, 12 Sep 2024 12:50:22 +0000
Message-ID: <341361.c2346199869@nixpkgs.nixlore.dev>
In-Reply-To: <341361@nixpkgs.nixlore.dev>
References: <341361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341361#issuecomment-2346199869
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a fix for this other than you using the `package` option and `overrideAttrs` to rebuild the package with your custom sub-folder.
