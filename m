From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Sat, 17 May 2025 03:21:17 +0000
Message-ID: <407078.c2888015582@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2888015582
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have opened an issue upstream but I believe we have to address this somehow in the meantime.

Why? If the default is wrong that should be fixed upstream, not by us.

> In one hand, yes, it may be considered as me pushing an opinionated default.

It is.

>  In the other, it doesn't match the expectations of the user when using scripted initrd (which I think most distros do?)

You should provide evidence that most distros do this. Because the ones I've tested (Fedora and Ubuntu) do not.

> Maybe for now we could instead have an option that makes it so if it's toggled on all devices will have tries=0?

I really do not see the point when it's so easy to just add it to `crypttabExtraOpts`.
