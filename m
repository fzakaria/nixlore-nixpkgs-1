From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Wed, 10 Jan 2024 01:20:04 +0000
Message-ID: <279894.c1884042641@nixpkgs.nixlore.dev>
In-Reply-To: <279894@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#issuecomment-1884042641
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default of the new option will lock out some lazy users of existing systems and new users cannot simply copy or curl an ssh key to a freshly installed system or a system booted from a plain install medium as documented in many places around the internet. IMHO users expect the software to behave as documented upstream. Even though I do have openssh configured like this manually on my systems, I'm not sure we should go down that route by default.
