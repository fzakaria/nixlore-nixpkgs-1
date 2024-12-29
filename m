From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lparchive2epub: init at 1.2.3
Date: Sun, 29 Dec 2024 22:35:51 +0000
Message-ID: <355068.c2564855745@nixpkgs.nixlore.dev>
In-Reply-To: <355068@nixpkgs.nixlore.dev>
References: <355068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355068#issuecomment-2564855745
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the long turnaround!

Fixed the formatting of the `meta` field, and changed `python3.pkgs` to `python3Packages`. I also added `pytestCheckHook`, as tests were added/fixed upstream.
