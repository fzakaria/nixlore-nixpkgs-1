From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama,llama-cpp: update ollama and fix llama-cpp shared libs on darwin
Date: Fri, 16 Feb 2024 06:25:58 +0000
Message-ID: <289165.c1947826294@nixpkgs.nixlore.dev>
In-Reply-To: <289165@nixpkgs.nixlore.dev>
References: <289165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289165#issuecomment-1947826294
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds now, but when I try to run it, it crashes the server and says `Error: Post "http://127.0.0.1:11434/api/chat": EOF`, and the logs complain of a segfault.
Full logs in [debug.log](https://github.com/NixOS/nixpkgs/files/14307222/debug.log).
