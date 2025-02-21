From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: make it easier to override Persistent setting of timers
Date: Fri, 21 Feb 2025 13:31:10 +0000
Message-ID: <373318.c2674562344@nixpkgs.nixlore.dev>
In-Reply-To: <373318@nixpkgs.nixlore.dev>
References: <373318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373318#issuecomment-2674562344
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where randomizedDelaySec is available as an option even though that is also a 1:1 mapping (minus the first capital letter), and I have to set Persistent somewhere else and use mkForce for it. Or I guess combine those two and mkForce both.

Hmm OK fair. I don't like these kinds of option much, but it doesn't make sense to arbitrarily enforce such a change on a single subsystem.

Anyways, ccing @adamcstephens
