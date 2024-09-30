From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: private-gpt: tensorflow-2.13.0 not supported for interpreter python3.12
Date: Mon, 30 Sep 2024 11:47:13 +0000
Message-ID: <345475.c2382964146@nixpkgs.nixlore.dev>
In-Reply-To: <345475@nixpkgs.nixlore.dev>
References: <345475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345475#issuecomment-2382964146
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to make tensorflow optional? since as a recommended usage, the model is running in Ollama or something else, and this project is just a frontend.

You can solve this issue by disabling keras in wandb for python 3.12 or bigger.
