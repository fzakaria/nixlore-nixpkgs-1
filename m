From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ffmpeg_6.0_=E2=86=92_6.1?=
Date: Sun, 26 Nov 2023 14:12:53 +0000
Message-ID: <266920.c1826795468@nixpkgs.nixlore.dev>
In-Reply-To: <266920@nixpkgs.nixlore.dev>
References: <266920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266920#issuecomment-1826795468
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build ffmpeg 6.1 but I needed to switch from nv-codec-headers-11 to nv-codec-headers-12, which is not up-to-date. So [this PR needs to be merged first](https://github.com/NixOS/nixpkgs/pull/260538).
