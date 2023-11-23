From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Thu, 23 Nov 2023 12:46:00 +0000
Message-ID: <269345.c1824372240@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1824372240
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I also had to end up spending more time than I would like to think about in the ANGLE code and <https://source.chromium.org/>, to trace back what is going on in `libGLESv2.so` and what it expects, to confirm that this would be a comprehensive-enough fix...)
