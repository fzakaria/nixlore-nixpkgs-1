From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] share-preview: init at 0.5.0
Date: Thu, 23 May 2024 04:42:01 +0000
Message-ID: <313676.c2126218348@nixpkgs.nixlore.dev>
In-Reply-To: <313676@nixpkgs.nixlore.dev>
References: <313676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313676#issuecomment-2126218348
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you also need at least `-Wno-error=incompatible-function-pointer-types` in `env.NIX_CFLAGS_COMPILE`. But I'm not sure if I'll be able to fix the package in the next few hours, before I lose connections on a long-distance train.
