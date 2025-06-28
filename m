From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydralauncher: 3.6.1 -> 3.6.2
Date: Sat, 28 Jun 2025 01:01:05 +0000
Message-ID: <420655.c3014787539@nixpkgs.nixlore.dev>
In-Reply-To: <420655@nixpkgs.nixlore.dev>
References: <420655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420655#issuecomment-3014787539
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, this package contains two binary blobs: `aria2c` and `7z`. So do we keep them there, patch those out, or build from source? This reminds me of https://github.com/NixOS/nixpkgs/issues/404663
