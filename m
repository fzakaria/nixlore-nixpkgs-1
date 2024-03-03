From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: expose `enableCET` as overridable argument, default `permissive`
Date: Sun, 03 Mar 2024 22:02:48 +0000
Message-ID: <288052.c1975373464@nixpkgs.nixlore.dev>
In-Reply-To: <288052@nixpkgs.nixlore.dev>
References: <288052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288052#issuecomment-1975373464
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> glibc 2.39 + linux kernel >=6.6 is the cause?

That and the fact that we haven't been building CET-enabled packages so far - I haven't added the hardening flag for that yet. So there's no _specific_ deadline for this, but it's another thing I'd like in place before I go adding hardening flags.
