From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monado: add conditional cmake flag for cudaSupport
Date: Sat, 12 Oct 2024 21:16:53 +0000
Message-ID: <347737.c2408702477@nixpkgs.nixlore.dev>
In-Reply-To: <347737@nixpkgs.nixlore.dev>
References: <347737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347737#issuecomment-2408702477
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build it locally using the following expression: `with import ./. {config.cudaSupport = true; config.allowUnfree = true;}; monado`

I'll approve this once ofborg pings me.
