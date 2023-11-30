From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perlless Activation - Tracking Issue
Date: Thu, 30 Nov 2023 10:10:55 +0000
Message-ID: <267982.c1833460410@nixpkgs.nixlore.dev>
In-Reply-To: <267982@nixpkgs.nixlore.dev>
References: <267982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267982#issuecomment-1833460410
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nikstur I don't know if this is the place to ask, but could you provide more details about the specific ways in which interpreters are an attack surface? The linked [document](https://pad.lassul.us/nixos-perlless-activation#) only states that they are, without showing how.

I'm interested in the same thing, and I don't feel like the question has really been answered.  All the comments in this thread are just link dumps.

> most importantly a link to the Mitre attack technique [T1059](https://attack.mitre.org/techniques/T1059/)

This is confused... just because Mitre lists something as having been used by BadGuys(tm) does not mean it is a good idea to get rid of it.  For example, all of the following are "Mitre attack techniques":

- [T1087 Local Accounts](https://attack.mitre.org/techniques/T1087/001/)
- [T1098 SSH Authorized Keys](https://attack.mitre.org/techniques/T1098/004/)
- [T1583 DNS servers](https://attack.mitre.org/techniques/T1583/002/)

Are we going to remove local accounts, ssh keys, and dns servers from NixOS?  SSH keys sure sound a lot scarier when you call them "MITRE Attack Technique T1098".  I found these three "attack techniques" by skimming just the first 5% of Mitre's list.

I heard this rumor that hackers even use the ALU in your CPU.  Ban all the ALUs!  Get rid of the adders!  Purge the multipliers!  Burn the floating-point unit with fire! :fire: :fire: :fire: 

Seriously.

The "all interpreters are bad" is really more of a cultural thing emanating from certain software companies that historically prefer a producer/consumer relationship rather than the collaborative kind of user-as-developer relationship that interpreters (like Nix!) engender.  That's fine, that's their preference.  But the campaign to spin it as a security matter borders on silliness.

All that being said, less perl in my life would be a great thing.  But the problem isn't interpreters, it's just perl.
