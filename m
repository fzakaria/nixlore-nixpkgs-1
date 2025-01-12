From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fex-emu
Date: Sun, 12 Jan 2025 13:01:50 +0000
Message-ID: <373165.c2585725509@nixpkgs.nixlore.dev>
In-Reply-To: <373165@nixpkgs.nixlore.dev>
References: <373165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373165#issuecomment-2585725509
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FEX plans to require ARMv8.4-a by mid-2025, so we might want to already package for that to be future proof: https://github.com/FEX-Emu/FEX/issues/4120

Not sure if there is any sane way to mark a package as requiring something higher than ARMv8 though.
