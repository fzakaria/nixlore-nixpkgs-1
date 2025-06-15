From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Sun, 15 Jun 2025 00:02:51 +0000
Message-ID: <414318.r2928901613@nixpkgs.nixlore.dev>
In-Reply-To: <414318@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#pullrequestreview-2928901613
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice, can confirm this works with my reader and card on nixos as long as I have `services.pcscd.enable = true`.

I got this to build from source once but it runs into the intentionally disabled signing feature so I guess this is the best we can do for now?
