From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: missing map view
Date: Mon, 28 Apr 2025 16:05:29 +0000
Message-ID: <402543.c2835757953@nixpkgs.nixlore.dev>
In-Reply-To: <402543@nixpkgs.nixlore.dev>
References: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543#issuecomment-2835757953
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `libsoup` dependency was removed because it was removed upstream, in https://github.com/NixOS/nixpkgs/pull/399086. 

And `rg libsoup` in Darktable's source code doesn't show anything besides a `brew` command to install it in MacOSX (probably a leftover).

Maybe some DT dependency depends on libsoup and is not enabled?
