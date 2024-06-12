From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Wed, 12 Jun 2024 10:46:52 +0000
Message-ID: <319053.c2162693713@nixpkgs.nixlore.dev>
In-Reply-To: <319053@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2162693713
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, looks like the tests use some models that are not bundled with the Git repo — how are you even supposed to get them, then?

EDIT: Apparently you're supposed to get them from https://huggingface.co/SWHL/RapidOCR/tree/main/PP-OCRv4, requiring each build to download >200MiB of models... Is the tradeoff of getting all the models working worth it?
