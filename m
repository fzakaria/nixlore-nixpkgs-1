From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.jupyterlab: 4.3.6 -> 4.4.1; python312Packages.notebook: 7.3.3 -> 7.4.1; build from source
Date: Tue, 29 Apr 2025 11:57:14 +0000
Message-ID: <402327.c2838539046@nixpkgs.nixlore.dev>
In-Reply-To: <402327@nixpkgs.nixlore.dev>
References: <402327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402327#issuecomment-2838539046
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the `python312Packages.notebook: build from source` commit that broke it - reverting 6de1a44bd29aaba5ce975c8ac1efcade3e99ebc3. does fix the build on aarch64 for me again.
