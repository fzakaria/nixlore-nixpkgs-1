From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Sun, 10 Nov 2024 01:11:06 +0000
Message-ID: <348427.c2466533489@nixpkgs.nixlore.dev>
In-Reply-To: <348427@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#issuecomment-2466533489
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'll fix those in a separate PR. I've removed that commit.
> 
> @l0b0 I ran the same checks, but with `-disable-indent-size`, because that's what seems to be used in the workflow:
> 
> [NixOS/nixpkgs/actions/runs/11760835386/workflow?pr=348427](https://github.com/NixOS/nixpkgs/actions/runs/11760835386/workflow?pr=348427)
> 
> So if it's not going to fail in the regular checks, I think it's fine if you don't fix the other files. It wouldn't hurt though. Up to you...

OIC, thanks! I didn't look at the indent size check. I'll leave it in for now, and see what people say. I assume the indent check is only disabled temporarily, until more files pass, but worst case that just means we'll commit the .editorconfig change itself. I'll split it into two commits to make this even easier.
