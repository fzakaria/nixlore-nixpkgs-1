From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gss
Date: Sat, 20 Jul 2024 16:07:22 +0000
Message-ID: <328689.c2241194028@nixpkgs.nixlore.dev>
In-Reply-To: <328689@nixpkgs.nixlore.dev>
References: <328689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328689#issuecomment-2241194028
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some change in stdenv must be causing this since it built fine a month ago and hardly anything else changed. I guess the build-host kernel is different too, if this is some libc jank..
