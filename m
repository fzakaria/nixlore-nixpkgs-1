From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 05 Jan 2025 13:18:28 +0000
Message-ID: <367695.c2571624336@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2571624336
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finished building, I think. Ollama now recognizes my GPU, but produces nonsensical output compared to CPU generation. Something is still broken.

Broken LLM weirdness
Used my quantization of Mythalion-13b, a character role-playing model, to test, because that produces the weirdest results. System prompt instructs the model to role-play a character named Abigail. Prompt:

> Hi, Abby. How are you?

CPU:

>  Hey there! I'm doing pretty well, actually. Just got back from a jog by the park and feeling great about it. Thanks for asking! How about yourself?
>
> P.S: Oh, and you can call me Abigail if that feels more natural to you :)

GPU:

> heA348,~sO6t..o,0x:
