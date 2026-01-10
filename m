From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: support to limit access to repos to read-only
Date: Sat, 10 Jan 2026 14:51:04 +0000
Message-ID: <358734.c3732931536@nixpkgs.nixlore.dev>
In-Reply-To: <358734@nixpkgs.nixlore.dev>
References: <358734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358734#issuecomment-3732931536
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ypid Is this change still required in light of the store permissions added to borg in https://github.com/borgbackup/borg/pull/8837 ?

Also, if this is still relevant: Could you motivate your change? Your example above leaves one just head scratching, to be honest.
