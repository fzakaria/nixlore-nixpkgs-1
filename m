From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 17.1.1 -> 17.1.2
Date: Mon, 15 Jul 2024 09:10:35 +0000
Message-ID: <326259.c2228033459@nixpkgs.nixlore.dev>
In-Reply-To: <326259@nixpkgs.nixlore.dev>
References: <326259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326259#issuecomment-2228033459
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your suggestions! I un-vendored `sidekiq` and the issue no longer appears (at least for me).

@ofborg build nixosTests.gitlab
