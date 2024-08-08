From: "xypine" <xypine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bundletool` relies on dynamically linked executables
Date: Thu, 08 Aug 2024 11:19:29 +0000
Message-ID: <303505.c2275574392@nixpkgs.nixlore.dev>
In-Reply-To: <303505@nixpkgs.nixlore.dev>
References: <303505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303505#issuecomment-2275574392
X-GitHub-Login: xypine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bundletool accepts the --aapt2 argument, which was sufficient for my use case.

For example: `bundletool --aapt2=$ANDROID_SDK_ROOT/build-tools/34.0.0/aapt2`
