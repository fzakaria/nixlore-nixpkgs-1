From: "xrun1" <xrun1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SVP broken by mpv 0.37.0's vf-del removal
Date: Wed, 13 Mar 2024 03:22:17 +0000
Message-ID: <295429.c1993305431@nixpkgs.nixlore.dev>
In-Reply-To: <295429@nixpkgs.nixlore.dev>
References: <295429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295429#issuecomment-1993305431
X-GitHub-Login: xrun1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple questions:
1. When the mpv package gets updated, it might break building SVP with the patch. Do github checks catch these cases, or will the SVP package just be broken until someone else notices?
2. Should I give you push access to the forked repo, to rebase and regenerate the patch as needed? I rarely update my system, so the repo will likely be left randomly outdated until I have to take care of it.
3. Can you make the SVP package take `mpv-unwrapped` and `wrapAttrs` overridable parameters, so that it isn't so hard to e.g. add scripts to the internal mpv?
4. Trying to make a standard external mpv connect to SVP will fail since it won't be patched, is there a good way to indicate to users that they should install `pkgs.svp.mpv` in their environment? The parameters mentioned above should probably also be made known.
