From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mk-python-derivation: avoid conversion of disabledTestPaths list to string
Date: Mon, 27 Jan 2025 11:32:21 +0000
Message-ID: <377266.c2615511945@nixpkgs.nixlore.dev>
In-Reply-To: <377266@nixpkgs.nixlore.dev>
References: <377266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377266#issuecomment-2615511945
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found that this issue might be solved by https://github.com/NixOS/nixpkgs/pull/347194/commits/26f09762a84387d1891f2effeb6f5071ff921b4f which is now in `staging`.
