From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dynamicBoost option breaks nixos-rebuild switch when new kernel comes out
Date: Fri, 13 Dec 2024 19:46:55 +0000
Message-ID: <364986.c2542171076@nixpkgs.nixlore.dev>
In-Reply-To: <364986@nixpkgs.nixlore.dev>
References: <364986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364986#issuecomment-2542171076
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah you just need to `nixos-rebuild boot && reboot`
You're switching graphics drivers... That requires a reboot
