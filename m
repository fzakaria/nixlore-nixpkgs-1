From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb
Date: Sun, 12 Jul 2026 09:02:49 +0000
Message-ID: <321226.c4950616005@nixpkgs.nixlore.dev>
In-Reply-To: <321226@nixpkgs.nixlore.dev>
References: <321226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321226#issuecomment-4950616005
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now working: [hydra.nixos.org/build/202133084](https://hydra.nixos.org/build/202133084)

That's a 2022 build, after that `mongodb` became unfree and Hydra no longer builds it.
Technically that specific build error was fixed, but `mongodb` recently broke, I opened a new issue: https://github.com/NixOS/nixpkgs/issues/540988
