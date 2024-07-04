From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix cuda support
Date: Thu, 04 Jul 2024 20:06:46 +0000
Message-ID: <324616.c2209517769@nixpkgs.nixlore.dev>
In-Reply-To: <324616@nixpkgs.nixlore.dev>
References: <324616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324616#issuecomment-2209517769
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, the cuda stuff is successfully built with a fake `CUDA_LIB_DIR`: the variable is seemingly only (ab)used for https://github.com/ollama/ollama/blob/4d71c559b21ec9207a328b824ce534bdbaf59f2d/llm/generate/gen_linux.sh#L188-L205 which we surely could make irrelevant (if it isn't yet)
