From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: Correct podman systemd service name
Date: Sat, 19 Jul 2025 10:28:05 +0000
Message-ID: <425170.r3035323057@nixpkgs.nixlore.dev>
In-Reply-To: <425170@nixpkgs.nixlore.dev>
References: <425170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425170#pullrequestreview-3035323057
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Would you mind making use of `serviceName` in a few (not all) of the VM tests affecting podman containers? That way we'd make sure to not regress on this again.
