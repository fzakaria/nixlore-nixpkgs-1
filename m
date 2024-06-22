From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/geoclue2: not working because Mozilla Location Service is retiring
Date: Sat, 22 Jun 2024 14:40:04 +0000
Message-ID: <321121.c2184056772@nixpkgs.nixlore.dev>
In-Reply-To: <321121@nixpkgs.nixlore.dev>
References: <321121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321121#issuecomment-2184056772
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to note that for anyone who comes across this issue and has enabled `services.automatic-timezoned.enable = true;`, this is now the reason it no longer works.
