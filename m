From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jefferson: relax cstruct dependency
Date: Mon, 10 Feb 2025 16:14:25 +0000
Message-ID: <380735.c2648548887@nixpkgs.nixlore.dev>
In-Reply-To: <380735@nixpkgs.nixlore.dev>
References: <380735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380735#issuecomment-2648548887
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM! BTW, I reported this upstream: [onekey-sec/jefferson#20](https://github.com/onekey-sec/jefferson/pull/20)

Merged but no new release yet, so I guess we should continue working with the relaxed dependency.

Mentioned diffoscope update pr above fixes diffoscope, which is currently broken on master, depends on this change.

How to proceed with this? Can we simply merge this pr, because the marked as broken packages are broken anyway right now?
