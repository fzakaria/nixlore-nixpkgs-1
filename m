From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlementine-icons: 1.9.0 -> 1.10.0
Date: Mon, 30 Jun 2025 17:39:15 +0000
Message-ID: <421286.c3020141190@nixpkgs.nixlore.dev>
In-Reply-To: <421286@nixpkgs.nixlore.dev>
References: <421286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421286#issuecomment-3020141190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review won't rebuild parabolic-qt since it's not built by default, it may be a good idea to have a separate drv directory for parabolic-qt for this to happen which would also better advertise parabolic-qt as well as not make nixpkgs user have to override and rebuild the pkg on their configurations.
