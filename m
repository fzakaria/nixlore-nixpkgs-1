From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 3.2 -> 3.3
Date: Sun, 22 Dec 2024 06:31:23 +0000
Message-ID: <367303.c2558349185@nixpkgs.nixlore.dev>
In-Reply-To: <367303@nixpkgs.nixlore.dev>
References: <367303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367303#issuecomment-2558349185
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would go to master as this time `iwd` update does not need `ell` update. But the needed `ell` version is only present in `staging-next`. Thus the `staging-next` target.
