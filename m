From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_24: 1.24rc3 -> 1.24.0
Date: Tue, 11 Feb 2025 23:33:33 +0000
Message-ID: <381249.c2652296382@nixpkgs.nixlore.dev>
In-Reply-To: <381249@nixpkgs.nixlore.dev>
References: <381249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381249#issuecomment-2652296382
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this need to go to staging ? i assume there are not a lot of packages using 1.24 yet

No, only the default version of go (currently 1.23) needs to go through staging because it causes a mass rebuild of buildGoModule.
