From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ollama and ollama-webui as NixOS modules
Date: Tue, 12 Mar 2024 16:08:05 +0000
Message-ID: <273556.c1992021411@nixpkgs.nixlore.dev>
In-Reply-To: <273556@nixpkgs.nixlore.dev>
References: <273556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273556#issuecomment-1992021411
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone here know why the `host` and `port` options ended up being merged into one option, `listenAddress`?
Is there any reason to keep it like this? I feel like keeping them separate is more modular/clean.

Also, @siph, I'm considering archiving [`ollama-flake`](https://github.com/abysssol/ollama-flake) since ollama is being kept up to date in nixpkgs.
Do you have any reason not to? Some usecase where a flake is preferable to using `nixpkgs`?
