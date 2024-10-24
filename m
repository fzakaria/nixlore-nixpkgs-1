From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: fix darwin build
Date: Thu, 24 Oct 2024 18:54:08 +0000
Message-ID: <350853.r2393484462@nixpkgs.nixlore.dev>
In-Reply-To: <350853@nixpkgs.nixlore.dev>
References: <350853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350853#pullrequestreview-2393484462
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Those couple tests are doing really weird regexp matching on compiler flags so I think it’s fine to skip them on all platforms.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
