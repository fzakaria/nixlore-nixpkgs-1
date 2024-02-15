From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Thu, 15 Feb 2024 22:59:48 +0000
Message-ID: <289108.c1947477455@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947477455
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should keep the llama-cpp part in a separate package to not increase the packaging effort. llama-cpp is useful even without ollama, that's why I put it into a separate package in the first place. See #257760
