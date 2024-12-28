From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Sat, 28 Dec 2024 10:38:10 +0000
Message-ID: <368672.c2564292469@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2564292469
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first bad commit: [a1c1180ac8e7f7201ec615e62653ec33aed7f0b6] libuv: 1.48.0 -> 1.49.2

It seems I took a way too early bad commit. As this error has nothing to do with the current issue.
