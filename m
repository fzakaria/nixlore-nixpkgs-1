From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sbcl: 2.5.2 -> 2.5.4
Date: Fri, 02 May 2025 07:25:26 +0000
Message-ID: <394767.c2846548610@nixpkgs.nixlore.dev>
In-Reply-To: <394767@nixpkgs.nixlore.dev>
References: <394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394767#issuecomment-2846548610
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's complicated is that SBCL is good enough with «major» stability, that the minor issues of some interface being considered internal (but still being irreplaceable) crop up at patchlevel bumps with the same chance as for technically-minor-version bumps…
