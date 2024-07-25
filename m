From: "21CSM" <21CSM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.3.4 -> 5.4.1
Date: Thu, 25 Jul 2024 20:52:23 +0000
Message-ID: <329842.c2251375883@nixpkgs.nixlore.dev>
In-Reply-To: <329842@nixpkgs.nixlore.dev>
References: <329842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329842#issuecomment-2251375883
X-GitHub-Login: 21CSM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like OpenCL support was dropped in [tesseract-ocr/tesseract#4220](https://github.com/tesseract-ocr/tesseract/pull/4220). Removing `opencl-headers` from `buildInputs` still builds for me.
> 
> Edit: Building with and without `opencl-headers` seems to produce identical binaries, except for the different out path of course.

Thanks - it built for me and was able to test and works fine without opencl-headers. Addressed, and fixed some formatting.
