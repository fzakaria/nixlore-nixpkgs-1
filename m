From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate `pkgs/top-level/impure.nix`
Date: Wed, 04 Sep 2024 22:10:48 +0000
Message-ID: <339635.c2330241836@nixpkgs.nixlore.dev>
In-Reply-To: <339635@nixpkgs.nixlore.dev>
References: <339635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339635#issuecomment-2330241836
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to believe that no one is putting anything in environment variables and user directories to manipulate the outcome of Nix evaluations any more.

Unfortunately that's not the case (I for one do) but I agree it's best to move towards purer eval.
