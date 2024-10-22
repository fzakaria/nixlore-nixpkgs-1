From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Tue, 22 Oct 2024 09:35:48 +0000
Message-ID: <334195.c2428781605@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2428781605
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch is bad and has caused us problems. Avoiding it would be one of the benefits of switching we discussed when running into issues with `wlroots` recently because of it. We would have to either propagate more packages or (preferably) figure out a way to have absolute paths to private `.pc` dependencies.
