From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diffusers: 0.31.0 -> 0.32.2
Date: Fri, 31 Jan 2025 09:51:54 +0000
Message-ID: <377962.c2626793091@nixpkgs.nixlore.dev>
In-Reply-To: <377962@nixpkgs.nixlore.dev>
References: <377962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377962#issuecomment-2626793091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python312Packages.diffusers.tests` builds fine on:
- [x] `x86_64-linux`
- [x] `aarch64-linux`
- [ ] `x86_64-darwin` (does not evaluate as one of the test dependencies is not available here)
- [x] `aarch64-darwin`
