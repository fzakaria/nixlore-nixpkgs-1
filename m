From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Vulkan 1.3.275
Date: Sun, 21 Jan 2024 10:10:27 +0000
Message-ID: <281591.c1902578906@nixpkgs.nixlore.dev>
In-Reply-To: <281591@nixpkgs.nixlore.dev>
References: <281591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281591#issuecomment-1902578906
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why this was merged as-is since it breaks subsequent CI due to disregarding the `pkgs/by-name` policy: https://github.com/NixOS/nixpkgs/actions/runs/7600068348/job/20697863923?pr=282473
