From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix evaluation with cudaSupport
Date: Wed, 06 Mar 2024 21:18:27 +0000
Message-ID: <291874.c1981802938@nixpkgs.nixlore.dev>
In-Reply-To: <291874@nixpkgs.nixlore.dev>
References: <291874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291874#issuecomment-1981802938
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think originally it was only `lib.cmakeBool` for the cuda flags and then we added the `lib.cmakeFeature` calls towards the end
