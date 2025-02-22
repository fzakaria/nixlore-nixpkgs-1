From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aggregate6: 1.0.12 -> 1.0.14
Date: Sat, 22 Feb 2025 00:13:25 +0000
Message-ID: <383160.c2675858888@nixpkgs.nixlore.dev>
In-Reply-To: <383160@nixpkgs.nixlore.dev>
References: <383160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383160#issuecomment-2675858888
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the GitHub search, I [found](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20path%3Apkgs%2Fdevelopment%2Fpython-modules%20versionCheckHook&type=code) that a lot of Python packages seem to add `versionCheckHook` to `nativeCheckInputs` instead of `nativeInstallCheckInputs` which solves the issue for me.
