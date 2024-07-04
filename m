From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix cuda support
Date: Thu, 04 Jul 2024 17:51:50 +0000
Message-ID: <324616.c2209405257@nixpkgs.nixlore.dev>
In-Reply-To: <324616@nixpkgs.nixlore.dev>
References: <324616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324616#issuecomment-2209405257
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yshui Has ollama-cuda been tested and found to actually use the gpu? Is `CUDAToolkit_ROOT = cudaToolkit;` not a necessary env var?

@SomeoneSerge Why was such a significant change made in #323056 to the ollama package without testing that cuda actually detects and uses the gpu? Such a change seems like it should have been a separate pull request anyway.
