From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Wed, 27 Mar 2024 22:49:15 +0000
Message-ID: <278981.c2024113221@nixpkgs.nixlore.dev>
In-Reply-To: <278981@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#issuecomment-2024113221
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `environmentFile` and `logLevel` options even though I think the number of module options should rather be kept as low as possible. I also confirmed that environment variables take precedence over config options.
