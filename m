From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Mon, 30 Oct 2023 18:06:51 +0000
Message-ID: <263242.c1785779405@nixpkgs.nixlore.dev>
In-Reply-To: <263242@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#issuecomment-1785779405
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > LGTM! built and ran on x64 linux. verified python-3.11 via `nix-store -q --references`
> 
> I assume songs played fine here, correct?

it is playing songs for me.
try removing `~/.cache/gstreamer-1.0` and trying again.
