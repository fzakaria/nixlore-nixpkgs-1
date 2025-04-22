From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84Extensions.ctype: remove flaky test for `aarch64-darwin`
Date: Tue, 22 Apr 2025 11:03:36 +0000
Message-ID: <398521.c2820966347@nixpkgs.nixlore.dev>
In-Reply-To: <398521@nixpkgs.nixlore.dev>
References: <398521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398521#issuecomment-2820966347
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol php81Extensions.ctype fails https://hydra.nixos.org/build/295112397/nixlog/2
most likely rm -f would solve the problem 

If you don't have time I'll PR it this evening
