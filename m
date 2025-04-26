From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Videos don't play - hardware video decoding using libva fails on nvidia
Date: Sat, 26 Apr 2025 13:32:20 +0000
Message-ID: <401985.c2832201207@nixpkgs.nixlore.dev>
In-Reply-To: <401985@nixpkgs.nixlore.dev>
References: <401985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401985#issuecomment-2832201207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run Firefox with `MOZ_LOG="PlatformDecoderModule:5"` from the terminal, try to play a video and post the logs.
