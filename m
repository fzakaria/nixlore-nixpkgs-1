From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pinchflat
Date: Wed, 09 Apr 2025 14:48:17 +0000
Message-ID: <351127.c2789997693@nixpkgs.nixlore.dev>
In-Reply-To: <351127@nixpkgs.nixlore.dev>
References: <351127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351127#issuecomment-2789997693
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are! That's the issue: no matter what I set the permissions to (chmod 777) it still will complain it's in a read-only partition. It doesn't complain when in the state directory, but the state directory is hidden in a "private" folder and I'm reluctant to give that whole thing 777 permissions.
> 
> I'm pretty sure it's some sort of peculiarity with nix, perhaps with the dynamic user thing.

I can't really help you with this unless you provide logs.

Btw I have it running with an external media dir without issue 😅
