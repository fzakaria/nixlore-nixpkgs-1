From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix masked systemd service
Date: Thu, 10 Apr 2025 17:44:48 +0000
Message-ID: <396307.r2757734892@nixpkgs.nixlore.dev>
In-Reply-To: <396307@nixpkgs.nixlore.dev>
References: <396307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396307#pullrequestreview-2757734892
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMO,you should leave this as `concatStringsSep`, as it is more clear what it is doing vs `toString` on a list.

I imagine there isn't a difference, but worth asking: Does `FLAGS` vs `ExecStart` change any behavior downstream of the module?

Besides those, looks good to me
