From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onnxruntime: fails to run with CUDA execution provider
Date: Tue, 11 Jun 2024 22:46:17 +0000
Message-ID: <310860.c2161723326@nixpkgs.nixlore.dev>
In-Reply-To: <310860@nixpkgs.nixlore.dev>
References: <310860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310860#issuecomment-2161723326
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error No Op registered for SimplifiedLayerNormalization with domain_version of 14

This looks like we may just need to update the onnxruntime, if the model you're using is generated using newer nodes
