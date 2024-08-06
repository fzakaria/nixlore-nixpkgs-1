From: "kieeps" <kieeps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teleport unable to find getent binary
Date: Tue, 06 Aug 2024 15:06:10 +0000
Message-ID: <315389.c2271521839@nixpkgs.nixlore.dev>
In-Reply-To: <315389@nixpkgs.nixlore.dev>
References: <315389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315389#issuecomment-2271521839
X-GitHub-Login: kieeps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinas  i had the same error as OP on Teleport16.

That line fixed it for me tho :)

~~seems to be some other problems tho...
`listen unix /nix/store/b010nrmsvsc2cmvp1k2ziwx7qjai43hr-teleport/debug.sock: bind: read-only file system`~~

nevermind.... seems like a reboot fixed that :)
