From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] sudo-rs: 0.2.1 -> 0.2.2
Date: Thu, 02 May 2024 18:11:16 +0000
Message-ID: <308581.c2091201693@nixpkgs.nixlore.dev>
In-Reply-To: <308581@nixpkgs.nixlore.dev>
References: <308581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308581#issuecomment-2091201693
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo-rs 0.2.2 fixed a [crash](https://github.com/memorysafety/sudo-rs/issues/824) in its syslog code
Upstream developers and myself agree this ought to be fixed in 23.11
