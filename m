From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.ement is broken
Date: Tue, 30 Jul 2024 10:20:10 +0000
Message-ID: <331026.c2258002669@nixpkgs.nixlore.dev>
In-Reply-To: <331026@nixpkgs.nixlore.dev>
References: <331026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331026#issuecomment-2258002669
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by a configuration file also called `persist.el` -- sorry for the noise.
