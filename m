From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossdmk: init at 1.0.0
Date: Thu, 24 Apr 2025 03:52:59 +0000
Message-ID: <401066.r2789492630@nixpkgs.nixlore.dev>
In-Reply-To: <401066@nixpkgs.nixlore.dev>
References: <401066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401066#pullrequestreview-2789492630
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

package overall LGTM. However, I don't really see a reason for it to be included in nixpkgs. This package seems highly specialized, is brand new (less than 24 hours), and has 0 github stars. That being said, I am not the authority on this.

I encourage you to add a flake.nix to your project. That will make it easier to import into your own system configuration. Plus you get to learn how flakes work.
