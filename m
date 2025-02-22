From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Sat, 22 Feb 2025 14:55:13 +0000
Message-ID: <383973.r2634852330@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#pullrequestreview-2634852330
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, provided that tests pass... which should be a non-issue, are there do not seem to be tests for the resolved module yet.  :sweat: 

(I don't even know why OfBorg is attempting to test “nixos/systemd-resolved” ; I guess it tried extracting that from the PR's title for some reason?)

Reviewed-by: nicoonoclaste <nicoonoclaste@users.noreply.github.com>
