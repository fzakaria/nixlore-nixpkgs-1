From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Sat, 27 Jan 2024 22:51:20 +0000
Message-ID: <278343.c1913358260@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#issuecomment-1913358260
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused about the license. It says LGPLv3+ in the readme, but there's both `COPYING.LESSER` (LGPLv3+) and `COPYING` (GPLv3+). I can't seem to find any files explicitly licensed under GPLv3 though... Should we ask upstream for clarification?

In the README is reported: `License: LGPLv3+`. But I think we can assign both of them inside the meta.information.
