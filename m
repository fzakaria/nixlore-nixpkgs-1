From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: remove kvm requirement when exporting images
Date: Tue, 16 Jul 2024 08:45:14 +0000
Message-ID: <314288.r2179599601@nixpkgs.nixlore.dev>
In-Reply-To: <314288@nixpkgs.nixlore.dev>
References: <314288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314288#pullrequestreview-2179599601
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can `undocker` preserve all the weird filesystem metadata that can occur in layer tarballs, such as permissions / `setuid` bits / xattrs / sparse files?
