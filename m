From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sat, 24 Feb 2024 14:53:57 +0000
Message-ID: <289513.c1962393581@nixpkgs.nixlore.dev>
In-Reply-To: <289513@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#issuecomment-1962393581
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I've updated to latest 2252, I've rephrased the PR text, and I've added vulcan in the the non broken logic.

If anyone has any other comments on this PR please let me know.


Separately I have a question for @SomeoneSerge .
We had a discussion about ollama, that is doing a custom install step hardcoding a path for llama-cpp. You rightfully suggested that they should use pkg-config to locate the .so files. In order for ollama to be able to use package config, llama-cpp has to define a .pc file, correct ?
(you'll have to excuse my lack of knowledge in the c++/c build tooling system).
