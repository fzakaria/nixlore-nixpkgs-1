From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Fri, 07 Jun 2024 09:10:18 +0000
Message-ID: <305586.c2154422910@nixpkgs.nixlore.dev>
In-Reply-To: <305586@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#issuecomment-2154422910
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been testing plenty of things. I added llama-index-embeddings-ollama in: nativeBuildInputs, buildInputs, propagatedBuildInputs and dependencies... but it never get found by private-gpt.

Is the reference actually retained in the `withPackages` environment though? Does the import work in a REPL?
