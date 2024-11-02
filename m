From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: run systemd-run with / as the working directory
Date: Sat, 02 Nov 2024 17:02:05 +0000
Message-ID: <353079.c2453048892@nixpkgs.nixlore.dev>
In-Reply-To: <353079@nixpkgs.nixlore.dev>
References: <353079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353079#issuecomment-2453048892
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the previous non‐`systemd-run` behaviour didn’t move out of the current directory and so it was picked to maximize compatibility? Though in this case it makes the environment less uniform and introduces issues like you described, so I don’t think that’s a good thing when part of the point of using `systemd-run` is to reduce environmental dependencies like that.
