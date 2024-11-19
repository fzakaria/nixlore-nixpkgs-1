From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama does not use gpu acceleration on 7900xtx
Date: Tue, 19 Nov 2024 18:36:03 +0000
Message-ID: <357345.c2486464432@nixpkgs.nixlore.dev>
In-Reply-To: <357345@nixpkgs.nixlore.dev>
References: <357345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357345#issuecomment-2486464432
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried setting [`services.ollama.rocmOverrideGfx`](https://search.nixos.org/options?channel=unstable&show=services.ollama.rocmOverrideGfx&from=0&size=50&sort=relevance&type=packages&query=ollama.rocmOverrideGfx) to something that your GPU might support? For example `11.0.0`.
