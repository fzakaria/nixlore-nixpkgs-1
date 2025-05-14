From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: optimize, use multiple cores
Date: Wed, 14 May 2025 07:57:10 +0000
Message-ID: <406922.c2879152375@nixpkgs.nixlore.dev>
In-Reply-To: <406922@nixpkgs.nixlore.dev>
References: <406922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406922#issuecomment-2879152375
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another change with further optimization. It now calls gzip directly instead of going through an extra shell.
As discussed with @Mic92, this should not affect the behavior (see commit message).
