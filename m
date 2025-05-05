From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 293 -> 294
Date: Mon, 05 May 2025 06:53:20 +0000
Message-ID: <398213.c2850072732@nixpkgs.nixlore.dev>
In-Reply-To: <398213@nixpkgs.nixlore.dev>
References: <398213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398213#issuecomment-2850072732
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The retargeting shouldn't matter much, as `staging-next` is about to be merged.  It made sense to me due to this update fixing build of `diffoscope` on `master..staging-next` because https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1102658
