From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add cudart_static to cuda dependencies
Date: Wed, 10 Apr 2024 22:47:38 +0000
Message-ID: <303230.c2048558358@nixpkgs.nixlore.dev>
In-Reply-To: <303230@nixpkgs.nixlore.dev>
References: <303230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303230#issuecomment-2048558358
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this fixes the build and actually uses CUDA at runtime. Great!
