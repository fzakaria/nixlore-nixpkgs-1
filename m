From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL and no audio (both firefox-esr and firefox)
Date: Tue, 05 Dec 2023 15:25:46 +0000
Message-ID: <272269.c1841017192@nixpkgs.nixlore.dev>
In-Reply-To: <272269@nixpkgs.nixlore.dev>
References: <272269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1841017192
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Installing nix not via apt-get (as done previously) but as single-user installation (as described on the homepage) resolves the audio problem. The lack of WebGL continues, though (both firefox and firefox-bin)

Is this log message relevant?
[GFX1-]: glxtest: libEGL no displayERROR
