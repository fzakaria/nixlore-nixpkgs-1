From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 17.1.1 -> 17.1.2
Date: Thu, 11 Jul 2024 10:52:24 +0000
Message-ID: <326259.c2222620354@nixpkgs.nixlore.dev>
In-Reply-To: <326259@nixpkgs.nixlore.dev>
References: <326259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326259#issuecomment-2222620354
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FreeBSD port has seamingly fix this by replacing the vendored `sidekiq` gem with the original upstream version.

https://github.com/freebsd/freebsd-ports/blob/main/www/gitlab/files/patch-Gemfile#L79-L80
