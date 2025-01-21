From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher: fix overriding umu-launcher-unwrapped arg
Date: Tue, 21 Jan 2025 17:41:21 +0000
Message-ID: <375588.c2605368046@nixpkgs.nixlore.dev>
In-Reply-To: <375588@nixpkgs.nixlore.dev>
References: <375588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375588#issuecomment-2605368046
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a good reason there is a pkgs argument (pretty sure it's for handling cross-platform stuff correctly), and I doubt this is something we can afford to do.
