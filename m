From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fairseq: fix build
Date: Sun, 25 Feb 2024 13:44:26 +0000
Message-ID: <291227.c1962945620@nixpkgs.nixlore.dev>
In-Reply-To: <291227@nixpkgs.nixlore.dev>
References: <291227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291227#issuecomment-1962945620
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can achieve that with `meta.hydraPlatforms = [];`, but that should be a last resort ideally.
