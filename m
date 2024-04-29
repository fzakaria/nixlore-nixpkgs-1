From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ollama_0.1.31_=E2=86=92_0.1.32?=
Date: Mon, 29 Apr 2024 21:34:28 +0000
Message-ID: <304823.c2083717589@nixpkgs.nixlore.dev>
In-Reply-To: <304823@nixpkgs.nixlore.dev>
References: <304823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304823#issuecomment-2083717589
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, that was a different problem that broke ollama in an entirely separate way (#306654) (interestingly enough, both problems only affected rocm).

Apologies for being unable to keep ollama up to date, but it seems this might be beyond my abilities. I haven't entirely given up yet, but I'm not spending much time on this anymore.

Do you think it would be better to keep ollama up to date and just leave rocm broken?

Also, I updated my ollama flake to 0.1.32, if anyone wants to use that for now. https://github.com/abysssol/ollama-flake
