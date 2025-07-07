From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: Failed to create cgroup
Date: Mon, 07 Jul 2025 14:29:00 +0000
Message-ID: <387705.c3045427161@nixpkgs.nixlore.dev>
In-Reply-To: <387705@nixpkgs.nixlore.dev>
References: <387705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387705#issuecomment-3045427161
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's anything for us to do here in nixpkgs. That's a conflict between mullvad and lxc, so you'll need to take that question upstream.

I'm going to close this issue since this is a config or application conflict, not something that nixpkgs can fix.
