From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildFlutterApplication: prevent conflicting app directories
Date: Fri, 01 Nov 2024 13:55:45 +0000
Message-ID: <345404.c2451914086@nixpkgs.nixlore.dev>
In-Reply-To: <345404@nixpkgs.nixlore.dev>
References: <345404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345404#issuecomment-2451914086
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `ente-auth` and possibly other packages with a `postInstall`: #352749
