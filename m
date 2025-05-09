From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: fix broken search suggestion in default config
Date: Fri, 09 May 2025 18:32:24 +0000
Message-ID: <378797.r2829368679@nixpkgs.nixlore.dev>
In-Reply-To: <378797@nixpkgs.nixlore.dev>
References: <378797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378797#pullrequestreview-2829368679
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The old comment is broken (missing "nixpkgs" as a first argument) and we don't really promote the experimental, "new" cli commands yet, I think.

Also, this is only changing a comment so is probably fine.

Reviewed-by: phaer <phaer@users.noreply.github.com>
