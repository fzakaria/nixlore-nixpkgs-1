From: "vaavaav" <vaavaav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Sun, 15 Jun 2025 00:43:09 +0000
Message-ID: <414318.c2973398544@nixpkgs.nixlore.dev>
In-Reply-To: <414318@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#issuecomment-2973398544
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very nice, can confirm this works with my reader and card on nixos as long as I have `services.pcscd.enable = true`.
> 
> I got this to build from source once but it runs into the intentionally disabled signing feature so I guess this is the best we can do for now?

Been using this on my system (as a flake) for a few months now, and had no issues... except for the latency when selecting the file to sign. Unfortunately, this app has several questionable design decisions that forced me to use proot... I don't know if you suggest something different.
