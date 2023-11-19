From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: fix cross
Date: Sun, 19 Nov 2023 00:13:43 +0000
Message-ID: <266257.c1817685050@nixpkgs.nixlore.dev>
In-Reply-To: <266257@nixpkgs.nixlore.dev>
References: <266257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266257#issuecomment-1817685050
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.libaom` does _not_ build from x86_64 for me on master (653e323f3a5a62f4f640755e66297d8243dc0695). this patch fixes it.
