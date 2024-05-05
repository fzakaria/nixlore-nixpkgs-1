From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd NOT authorized for action: access_pcsc
Date: Sun, 05 May 2024 22:36:47 +0000
Message-ID: <290926.c2094976612@nixpkgs.nixlore.dev>
In-Reply-To: <290926@nixpkgs.nixlore.dev>
References: <290926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290926#issuecomment-2094976612
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue for the first time today after updating `nixos-unstable`.  The last time I updated was a couple weeks ago, which is strange considering this issue was reported in February.

@YaroKasear did you ever end up finding a resolution or workaround for this?

Edit: For context, I am running GNOME Desktop.

Edit 2: Here's what I get when I try to sign a commit with `pinentry-gnome3`:
```
May 05 18:49:02 tuvok gpg-agent[8519]: failed to read the secret key
May 05 18:49:02 tuvok gpg-agent[8519]: command 'PKSIGN' failed: Operation cancelled <Pinentry>
May 05 18:49:06 tuvok gpg-agent[8521]: scdaemon[8521]: pcsc_establish_context failed: internal error (0x80100001)
May 05 18:49:06 tuvok syncthing[2068]: [NZ7H6] INFO: Sent usage report (version 3)
May 05 18:49:07 tuvok gpg-agent[8521]: scdaemon[8521]: pcsc_establish_context failed: internal error (0x80100001)
May 05 18:49:08 tuvok gpg-agent[8521]: scdaemon[8521]: pcsc_establish_context failed: internal error (0x80100001)
May 05 18:49:10 tuvok gpg-agent[8521]: scdaemon[8521]: pcsc_establish_context failed: internal error (0x80100001)
May 05 18:49:11 tuvok gpg-agent[8519]: failed to read the secret key
May 05 18:49:11 tuvok gpg-agent[8519]: command 'PKSIGN' failed: Operation cancelled <Pinentry>
```
