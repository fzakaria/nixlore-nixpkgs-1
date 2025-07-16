From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright-driver.browsers
Date: Wed, 16 Jul 2025 06:21:01 +0000
Message-ID: <425505.c3077042049@nixpkgs.nixlore.dev>
In-Reply-To: <425505@nixpkgs.nixlore.dev>
References: <425505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425505#issuecomment-3077042049
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora webkit needs old version of libjxl. To debug the problem you should probably start from running git bisect between broken and working commits and find exact commit that introduced breaking change. It might be some change in libjxl derviation that override in pw driver does not handle properly.
