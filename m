From: "iffse" <iffse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pay-respects: add `runtimeRules` and `aiIntegration` options
Date: Fri, 03 Jan 2025 06:44:02 +0000
Message-ID: <357425.c2568759522@nixpkgs.nixlore.dev>
In-Reply-To: <357425@nixpkgs.nixlore.dev>
References: <357425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357425#issuecomment-2568759522
X-GitHub-Login: iffse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most LLM providers offer an OpenAI compatible API, so they can be used as drop-in replacements.

Have been looking to set up a llama locally/on server but the token speed is really miserable compared to Groq.

Given the simplicity of the task, I am looking into creating a NLP model instead of LLM model which will be much more faster.
