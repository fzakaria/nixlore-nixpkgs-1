From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pipewire with gstreamerSupport = false;
Date: Sat, 03 Aug 2024 08:30:58 +0000
Message-ID: <328854.c2266638328@nixpkgs.nixlore.dev>
In-Reply-To: <328854@nixpkgs.nixlore.dev>
References: <328854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328854#issuecomment-2266638328
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because we can't realistically maintain the exponential explosion of possible flag combinations.

How much maintenance burden does this actually cause? IMO the package options are one of Nixpkgs strengths (one of the things that attracted me, after I stopped working on Homebrew because package options started to be removed entirely), and they're critical for people working on systems where size matters.
