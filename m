From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Sun, 30 Jun 2024 14:19:20 +0000
Message-ID: <319008.rc1660190403@nixpkgs.nixlore.dev>
In-Reply-To: <319008.patch.e02af181fc6d@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.patch.e02af181fc6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1660190403
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    "--skip=gguf::gguf_tokenizer::tests::test_decode_llama"
> +    "--skip=gguf::gguf_tokenizer::tests::test_encode_gpt2"
> +    "--skip=gguf::gguf_tokenizer::tests::test_encode_llama"
> +    "--skip=sampler::tests::test_argmax"
> +    "--skip=sampler::tests::test_gumbel_speculative"
> +  ];
> +
> +  passthru = {

A runtime test showing (in the simplest and minimal way) how to use the package would be nice as well. I'm thinking approximately along the lines of 

- https://github.com/NixOS/nixpkgs/blob/780006118670cccb7a516966822f84e7a00e75ad/pkgs/development/python-modules/torch/gpu-checks.nix#L16-L27
- https://gist.github.com/SomeoneSerge/8207f77c78e92e787d6d1114b01ae51c#file-llama-2-7b-nix-L108-L117

Not a blocker
