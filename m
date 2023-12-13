From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.19.4 -> 0.20.2, python311Packages.transformers: 4.36.1 -> 4.36.2
Date: Wed, 13 Dec 2023 03:28:38 +0000
Message-ID: <273538.c1853210186@nixpkgs.nixlore.dev>
In-Reply-To: <273538@nixpkgs.nixlore.dev>
References: <273538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273538#issuecomment-1853210186
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've retried all the ctranslate2 failures, and they all build.
Apart from the jax failures, that leaves us just with gradio.
I've briefly had a look and the current version is 3.44.3 but latest is at 4.9, it requires also an update of gradio-client from 0.5.0 to 0.7.2
@pbsds in case you have time.
