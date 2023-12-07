From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildcatrust: use pep517 builder
Date: Thu, 07 Dec 2023 02:48:14 +0000
Message-ID: <272589.r1769024642@nixpkgs.nixlore.dev>
In-Reply-To: <272589@nixpkgs.nixlore.dev>
References: <272589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272589#pullrequestreview-1769024642
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine - we need to take some care to avoid introducing a dependency loop into building cacerts but flit-core should be fine.

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
