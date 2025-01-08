From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.05 -> 17.06
Date: Wed, 08 Jan 2025 22:43:58 +0000
Message-ID: <372044.c2578819891@nixpkgs.nixlore.dev>
In-Reply-To: <372044@nixpkgs.nixlore.dev>
References: <372044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372044#issuecomment-2578819891
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not manage to get `hydra-check` to print something concise and just ran `balatro kinect-audio-setup kissat linuxKernel.packages.linux_6_12.prl-tools portmod python312Packages.extractcode python312Packages.scancode-toolkit` builds locally against clean `master`. All packages fail the build or test. Some are related to yet unfixed `gcc-14` incompatibility. Some are failing in python test suite. Some are missing some non-free files. None build successfully.
