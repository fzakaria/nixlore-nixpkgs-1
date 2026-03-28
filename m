From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sat, 28 Mar 2026 21:55:42 +0000
Message-ID: <390356.c4148885425@nixpkgs.nixlore.dev>
In-Reply-To: <390356@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#issuecomment-4148885425
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it tries to connect to localhost, maybe it is sufficient to set  `__darwinAllowLocalNetworking = true`.
