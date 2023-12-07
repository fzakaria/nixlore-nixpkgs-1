From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Thu, 07 Dec 2023 20:53:14 +0000
Message-ID: <268618.c1846096871@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1846096871
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does it work if you patchelf them to these paths in the fixup phase, rather than trying to patch all consumers?
> 
> This worked, I have updated my branch to do this instead of setting `LD_LIBRARY_PATH`.

Nice!  Does `v4l2-relayd` now work too, or is this still an issue?
