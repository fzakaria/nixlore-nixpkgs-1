From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use libXNVCtrl purely
Date: Fri, 07 Jun 2024 21:39:53 +0000
Message-ID: <318092.r2105412242@nixpkgs.nixlore.dev>
In-Reply-To: <318092@nixpkgs.nixlore.dev>
References: <318092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318092#pullrequestreview-2105412242
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense, it's an X extension with embedded version support, the client should check that the corresponding server has the support it requires.

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
