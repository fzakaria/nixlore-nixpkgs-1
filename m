From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.15.1 -> 1.16.3
Date: Wed, 07 Feb 2024 17:00:08 +0000
Message-ID: <285821.c1932487517@nixpkgs.nixlore.dev>
In-Reply-To: <285821@nixpkgs.nixlore.dev>
References: <285821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285821#issuecomment-1932487517
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Here are some more detailed logs of the failing tests:

I think these errors are due to building onnxruntime with onnx 1.15 rather than 1.14 as expected by [upstream](https://github.com/microsoft/onnxruntime/blob/v1.16.3/cmake/deps.txt#L27).
