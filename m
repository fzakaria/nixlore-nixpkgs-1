From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 17 Sep 2024 16:33:53 +0000
Message-ID: <309025.c2356405560@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2356405560
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider the situation where someone configures a new multi-user nixos host with an updated stateVersion, and is subjected to complaints about the weird new default behaviour they "got no warning about".

That's a great point: a new install might still be carying pre-existing state... in its user's head.

> `false` is however a sane default and NixOS might as well advocate for more secure defaults among linux distros. I do not consider my concern a blocker.

It's fine, I think I sorted out a low-false-positive check we could use.
And in any case, thanks a lot for voicing & explaining those concerns anyhow  :heart:
