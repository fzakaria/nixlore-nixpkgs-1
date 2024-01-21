From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Sun, 21 Jan 2024 10:13:40 +0000
Message-ID: <269415.c1902581386@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1902581386
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why this was merged as-is since it breaks subsequent CI due to disregarding the `pkgs/by-name` policy: https://github.com/NixOS/nixpkgs/actions/runs/7600068348/job/20697863923?pr=282473
