From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Sat, 30 Nov 2024 20:33:56 +0000
Message-ID: <355894.c2509206416@nixpkgs.nixlore.dev>
In-Reply-To: <355894@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#issuecomment-2509206416
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now appended another commit because the `sile` derivation had two of the same issues brought up in this review: the cargo vendor tarball naming and needless dependencies that are developer-only tooling and not used to build or run the app.
