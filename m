From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: _7zz
Date: Sun, 03 Nov 2024 17:26:43 +0000
Message-ID: <353119.c2453503762@nixpkgs.nixlore.dev>
In-Reply-To: <353119@nixpkgs.nixlore.dev>
References: <353119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353119#issuecomment-2453503762
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danwdart instead of _7zz do `(_7zz.override { useUasm = true; })` or use a combination of overlays, overrideattrs and patches in github search and apply the commit this way
