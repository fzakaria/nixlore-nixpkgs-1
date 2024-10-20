From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangayomi: init at 0.3.55
Date: Sun, 20 Oct 2024 21:02:38 +0000
Message-ID: <286512.c2425221501@nixpkgs.nixlore.dev>
In-Reply-To: <286512@nixpkgs.nixlore.dev>
References: <286512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286512#issuecomment-2425221501
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After much struggling, I finally figured out the main issue I was running into: patches don't work on path-based pub dependencies, so I had to force it to use the build-tree.

After that, it was mostly the same as the older version.
