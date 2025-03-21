From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: don't crash interactive driver for failed subtests
Date: Fri, 21 Mar 2025 12:44:15 +0000
Message-ID: <370334.c2743261641@nixpkgs.nixlore.dev>
In-Reply-To: <370334@nixpkgs.nixlore.dev>
References: <370334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370334#issuecomment-2743261641
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw in https://github.com/NixOS/nixpkgs/pull/390996 I proposed to use the `ipython` integration of `ptpython` which deals with this in a more reasonable way.

With that, we get the same without adding more flags into the logger.
