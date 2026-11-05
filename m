From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building TensorFlow with CUDA but without NCCL
Date: Thu, 05 Nov 2026 03:48:16 +0000
Message-ID: <271077.c6649147871@nixpkgs.nixlore.dev>
In-Reply-To: <271077@nixpkgs.nixlore.dev>
References: <271077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271077#issuecomment-6649147871
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorFlow can now be configured to work without nccl

https://github.com/tensorflow/tensorflow/blob/c724676f17762a1784f5c56d12ec8c3d416c0520/.bazelrc#L44

Also there is no `linux_arm64_cuda` config, only `linux_arm64` which is cpu only from my limited undersanding

https://github.com/tensorflow/tensorflow/tree/master/ci/official/envs

edit :: so I think we need to request tensorflow to create `linux_arm64_cuda` binaries for this to work, no?
