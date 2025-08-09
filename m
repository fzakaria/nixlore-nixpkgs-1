From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: unvendor llama.cpp
Date: Sat, 09 Aug 2025 19:49:14 +0000
Message-ID: <323672.c3172061182@nixpkgs.nixlore.dev>
In-Reply-To: <323672@nixpkgs.nixlore.dev>
References: <323672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323672#issuecomment-3172061182
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ollama does not vendor llama.cpp as a submodule anymore and it seems that they are diverging further from llama.cpp significantly. :-/

Unvendoring llama.cpp does not make sense anymore.

Example: https://github.com/ollama/ollama/issues/11796
