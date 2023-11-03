From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: talosctl go vendor FOD fails to assemble with go 1.20, worked with 1.19
Date: Fri, 03 Nov 2023 20:20:18 +0000
Message-ID: <264127.c1793047254@nixpkgs.nixlore.dev>
In-Reply-To: <264127@nixpkgs.nixlore.dev>
References: <264127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264127#issuecomment-1793047254
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmh, `go.mod` also lists `go 1.20`. I assume it was configured in nixpkgs to 1.20 at some point (how else did we end up with that FOD hash), but then started to not be anymore?
> 
> I feel like there could be a better error message if you want to buildGoModule something with a go version that's too old what `go.mod` lists (both in the FOD, and in the later derivation)

starting go 1.21 we not going to have this issue anymore, because go version from go.mod will be treated as requirement
