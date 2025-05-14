From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.rapidocr-onnxruntime with CUDA
Date: Wed, 14 May 2025 18:20:01 +0000
Message-ID: <388681.c2881131295@nixpkgs.nixlore.dev>
In-Reply-To: <388681@nixpkgs.nixlore.dev>
References: <388681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388681#issuecomment-2881131295
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue while building open-webui, which depends on `python312Packages.rapidocr-onnxruntime`. I have manually applied https://github.com/NixOS/nixpkgs/pull/382920 and now `rapidocr-onnxruntime` builds successfully.
