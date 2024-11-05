From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: pin to nix 2.18
Date: Tue, 05 Nov 2024 11:41:42 +0000
Message-ID: <346816.c2456948189@nixpkgs.nixlore.dev>
In-Reply-To: <346816@nixpkgs.nixlore.dev>
References: <346816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346816#issuecomment-2456948189
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, pinning nix to 2.18 breaks the using of unsupported experimental features such as `pipe-operator`.

FYI: To use colmena with nix 2.24, `--impure` is needed.
