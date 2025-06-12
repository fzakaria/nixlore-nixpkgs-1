From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: run systemd-run with / as the working directory
Date: Thu, 12 Jun 2025 12:38:25 +0000
Message-ID: <353079.c2966549055@nixpkgs.nixlore.dev>
In-Reply-To: <353079@nixpkgs.nixlore.dev>
References: <353079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353079#issuecomment-2966549055
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like `--same-dir` is back in `nixos-rebuild-ng`, was this intentional?

No, I think my PR adding the `systemd-run` support was created before this one.

I will open another PR to remove it.
