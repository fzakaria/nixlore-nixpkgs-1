From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 17 Sep 2024 12:54:00 +0000
Message-ID: <309025.c2355683578@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2355683578
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you clarify whether/why you feel a warning is necessary when using the stateVersion mechanism?

stateVersion is a decent teaching measure if you only consider upgrades, but new installs are not so lucky. Consider the situation where someone configures a new multi-user nixos host with an updated stateVersion, and is subjected to complaints about the weird new default behaviour they "got no warning about".

`false` is however a sane default and NixOS might as well advocate for more secure defaults among linux distros. I do not consider my concern a blocker.
