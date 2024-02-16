From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama,llama-cpp: update ollama and fix llama-cpp shared libs on darwin
Date: Fri, 16 Feb 2024 02:51:20 +0000
Message-ID: <289165.c1947678046@nixpkgs.nixlore.dev>
In-Reply-To: <289165@nixpkgs.nixlore.dev>
References: <289165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289165#issuecomment-1947678046
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got `llm/payload_linux.go:7:12: pattern llama.cpp/build/linux/*/*/lib/*.so*: no matching files found`

this is because you need to run `go generate ./...`

see also [this branch of mine on 0.1.25](https://github.com/abysssol/nixpkgs/tree/update-ollama-pre-0.1.25)
