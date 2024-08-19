From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picard: pkgs/by-name migration
Date: Mon, 19 Aug 2024 14:29:28 +0000
Message-ID: <335810.c2296721174@nixpkgs.nixlore.dev>
In-Reply-To: <335810@nixpkgs.nixlore.dev>
References: <335810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335810#issuecomment-2296721174
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want to stall the `nixfmt` format?

I want to avoid it for some packages I maintain, because I'm hopeful that the format and the implementation may change in the future. Other dissatisfaction are mentioned here: https://discourse.nixos.org/t/satisfaction-survey-from-the-new-rfc-166-formatting/49758
