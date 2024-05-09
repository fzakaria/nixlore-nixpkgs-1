From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.modernx-zydezu: 0.2.9 -> 0.3.4
Date: Thu, 09 May 2024 11:40:25 +0000
Message-ID: <310064.r2047764139@nixpkgs.nixlore.dev>
In-Reply-To: <310064@nixpkgs.nixlore.dev>
References: <310064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310064#pullrequestreview-2047764139
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine on 'x86_64-linux` after manually changing hash.

Tested via `nix build --expr 'with import ./. {}; (wrapMpv mpv-unwrapped {scripts = [mpvScripts.modernx-zydezu];})' --impure`
