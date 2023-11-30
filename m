From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 1.17.4 -> 2.0.1
Date: Thu, 30 Nov 2023 01:29:23 +0000
Message-ID: <271025.r1756482481@nixpkgs.nixlore.dev>
In-Reply-To: <271025@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025#pullrequestreview-1756482481
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine. I probably wouldn't have removed the indirection via the `python` attribute on `paperless-ngx` immediately in case we need it again later.

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
