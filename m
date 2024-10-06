From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: mark as known vulnerable
Date: Sun, 06 Oct 2024 16:22:30 +0000
Message-ID: <346797.c2395496617@nixpkgs.nixlore.dev>
In-Reply-To: <346797@nixpkgs.nixlore.dev>
References: <346797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346797#issuecomment-2395496617
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that DuckStation is a different case since the upstream is actively hostile on legal grounds to packagers of even the last FOSS version and it’s unlikely we are in strict licence compliance. I still think we should probably remove it or at least set `hydraPlatforms = [ ];` to reduce our liability there; a disappearing upstream and a hostile one call for different responses. But yes, offering that kind of warning is why the problems infrastructure RFC was passed and is currently pending implementation.
