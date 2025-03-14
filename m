From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Fri, 14 Mar 2025 06:01:43 +0000
Message-ID: <344687.r2684390123@nixpkgs.nixlore.dev>
In-Reply-To: <344687@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#pullrequestreview-2684390123
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just as a suggestion if you want to take, I would squash `nixos: add test` and `nixos: added release notes` to `nixos: init` since it could be a cleaning git history. Which I have been told when there is a commit for example `fix: test`, it should be squashed but it's not needed if you don't want to do it since it could be classified as "meaningful commits". But everything else is LGTM.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
