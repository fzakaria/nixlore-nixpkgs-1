From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: programs run with steam-run cannot access steam game's tmp files
Date: Fri, 14 Feb 2025 06:36:33 +0000
Message-ID: <381923.c2658399270@nixpkgs.nixlore.dev>
In-Reply-To: <381923@nixpkgs.nixlore.dev>
References: <381923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381923#issuecomment-2658399270
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, steam-run can't really force itself into the same container, so the solution here is probably to allow `privateTmp` to be overridden again...
