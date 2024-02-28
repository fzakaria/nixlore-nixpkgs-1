From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Wed, 28 Feb 2024 16:57:57 +0000
Message-ID: <291405.c1969428293@nixpkgs.nixlore.dev>
In-Reply-To: <291405@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#issuecomment-1969428293
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd actually prefer a single `vlc-bin` attribute to install the intel64 variant on x86_64-darwin and the arm64 variant on aarch64-darwin, instead of `vlc-bin-macos-{arm64,intel64,universal}`.
