From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: mark as broken on darwin
Date: Sun, 12 Jan 2025 10:36:20 +0000
Message-ID: <372517.c2585679378@nixpkgs.nixlore.dev>
In-Reply-To: <372517@nixpkgs.nixlore.dev>
References: <372517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372517#issuecomment-2585679378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like a warning as error -- would've been better to just disable the warnings as errors given compiler bumps add more warnings. `NIX_CFLAGS_COMPILE = "-Wno-error";` would've fixed this.

Thanks for the pointer. I opened: #373145
