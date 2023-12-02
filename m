From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sat, 02 Dec 2023 17:45:12 +0000
Message-ID: <271071.c1837212829@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-1837212829
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it preferred to merge a mass breakage?

No, it should stay compatible anyways.

> I could squash it if you prefer.

I'd prefer one commit because it's much easier to digest and also revert. It's also easier to tell it's a tree-wide change when you're looking at the history of any file touched by this.
