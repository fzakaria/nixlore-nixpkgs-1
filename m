From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: missing runtime dependency `su`
Date: Fri, 27 Sep 2024 19:58:19 +0000
Message-ID: <344803.c2379963406@nixpkgs.nixlore.dev>
In-Reply-To: <344803@nixpkgs.nixlore.dev>
References: <344803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344803#issuecomment-2379963406
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, so I was thinking of maybe solving this in the module instead. There we could use the wrapper...
> 
> I would just add it to the PATH of the systemd service.

Correct yeah. I don't think anything can or should be done about using this package on a non-nixos distro for now. It should resolve the PATH fine anyways as long as its FHS compliant
