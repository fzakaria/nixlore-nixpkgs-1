From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Fri, 18 Jul 2025 15:26:42 +0000
Message-ID: <425419.c3089848453@nixpkgs.nixlore.dev>
In-Reply-To: <425419@nixpkgs.nixlore.dev>
References: <425419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425419#issuecomment-3089848453
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am kinda debating backporting the treewide commit that added `fetcherVersion = 1` to allow for easier backports in the future. I think treewides are usually not backported, but in this case it wouldn't cause any rebuilds and would only serve to explicitly set a default
