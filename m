From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dynamicBoost option breaks nixos-rebuild switch when new kernel comes out
Date: Fri, 13 Dec 2024 20:04:39 +0000
Message-ID: <364986.c2542218487@nixpkgs.nixlore.dev>
In-Reply-To: <364986@nixpkgs.nixlore.dev>
References: <364986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364986#issuecomment-2542218487
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well every time a new kernel comes out and the nvidia drivers rebuild, the "nixos-rebuild switch" command breaks with the dynamicboost option, i guess rebooting every update is an option.
