From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klee error: No module named 'distutils'
Date: Sun, 14 Jul 2024 07:04:22 +0000
Message-ID: <326927.c2227219805@nixpkgs.nixlore.dev>
In-Reply-To: <326927@nixpkgs.nixlore.dev>
References: <326927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326927#issuecomment-2227219805
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's an update to `stp`; I'll bump it after #327037 gets merged but those two changes should fix klee.
