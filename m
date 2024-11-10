From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Sun, 10 Nov 2024 01:08:41 +0000
Message-ID: <348427.c2466532931@nixpkgs.nixlore.dev>
In-Reply-To: <348427@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#issuecomment-2466532931
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll fix those in a separate PR. I've removed that commit.

@l0b0 I ran the same checks, but with `-disable-indent-size`, because that's what seems to be used in the workflow:

https://github.com/NixOS/nixpkgs/actions/runs/11760835386/workflow?pr=348427

So if it's not going to fail in the regular checks, I think it's fine if you don't fix the other files.  It wouldn't hurt though.  Up to you...
