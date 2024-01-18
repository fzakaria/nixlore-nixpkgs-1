From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1848->1892
Date: Thu, 18 Jan 2024 16:21:59 +0000
Message-ID: <281812.c1898803109@nixpkgs.nixlore.dev>
In-Reply-To: <281812@nixpkgs.nixlore.dev>
References: <281812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281812#issuecomment-1898803109
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge just in case you have time / an idea about how to include the .so files in the final build.
here is where ollama relies on .so files
https://github.com/jmorganca/ollama/blob/main/llm/payload_linux.go#L7
