From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.32.02 -> 6.32.04
Date: Wed, 14 Aug 2024 22:19:51 +0000
Message-ID: <334647.c2290017554@nixpkgs.nixlore.dev>
In-Reply-To: <334647@nixpkgs.nixlore.dev>
References: <334647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334647#issuecomment-2290017554
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks! Looks like it can work for me too!

By the way, I have made another change to the configuration flags, enabling `mathmore`. Probably the package was always meant to be built with it, because GSL is already one of the inputs. It's just that since ROOT 6.30, it's not enable by default anymore, so we have to do it manually.
