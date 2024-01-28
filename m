From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless.environmentFile doesn't accept complicated paths
Date: Sun, 28 Jan 2024 15:46:07 +0000
Message-ID: <280360.c1913639573@nixpkgs.nixlore.dev>
In-Reply-To: <280360@nixpkgs.nixlore.dev>
References: <280360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280360#issuecomment-1913639573
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently doing it with the absolute path and it's working fine. Should I close this issue? It's a bit weird that relative paths with more than one "/" don't work at all but I agree that it's probably a bad idea anyway.
