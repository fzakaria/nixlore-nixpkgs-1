From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Fri, 21 Mar 2025 20:59:28 +0000
Message-ID: <391329.c2744436648@nixpkgs.nixlore.dev>
In-Reply-To: <391329@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#issuecomment-2744436648
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to find an easy way to escape glob patterns for use in a shell script, I decided to just spawn an individual instance of `systemd-tmpfiles` for every path (pattern).
