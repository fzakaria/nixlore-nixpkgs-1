From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtModule: support finalAttrs
Date: Wed, 30 Oct 2024 21:45:03 +0000
Message-ID: <352466.r2406385643@nixpkgs.nixlore.dev>
In-Reply-To: <352466@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466#pullrequestreview-2406385643
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Didn’t notice the plugins change. This seems fine as a way to achieve that for now, but I’ll let @K900 take a look. I think we could avoid needing to change `qtModule` by just giving `qtwayland` a dependency on itself? But I guess overrides would act slightly differently.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
