From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: fix python api feature
Date: Thu, 02 May 2024 21:16:57 +0000
Message-ID: <307435.c2091658143@nixpkgs.nixlore.dev>
In-Reply-To: <307435@nixpkgs.nixlore.dev>
References: <307435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307435#issuecomment-2091658143
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also backport the updates from UHD 4.4 -> 4.6 but that feels a bit risky, and especially if you are using a flake setup, and you already compile your uhd for your project, I think it won't matter too much for you :). Thanks for you patience. :clinking_glasses:
