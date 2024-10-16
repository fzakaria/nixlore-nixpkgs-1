From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.onnx: clean up dependencies
Date: Wed, 16 Oct 2024 07:51:22 +0000
Message-ID: <348902.r2371503431@nixpkgs.nixlore.dev>
In-Reply-To: <348902@nixpkgs.nixlore.dev>
References: <348902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348902#pullrequestreview-2371503431
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM.

Our `onnxruntime` depends on onnx 1.16.0 (see https://github.com/microsoft/onnxruntime/blob/v1.18.1/cmake/deps.txt#L39), while the latest version depends on onnx 1.16.1 (see https://github.com/microsoft/onnxruntime/blob/v1.19.2/cmake/deps.txt#L39)

But as it seems to build it's probably okay.

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
