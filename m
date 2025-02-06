From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_sanitizer_api: add override
Date: Thu, 06 Feb 2025 20:25:24 +0000
Message-ID: <379695.c2640921448@nixpkgs.nixlore.dev>
In-Reply-To: <379695@nixpkgs.nixlore.dev>
References: <379695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379695#issuecomment-2640921448
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that the resulting binary does seem functional. For example I'm able to run the sample program [here](https://github.com/NVIDIA/compute-sanitizer-samples/tree/1e1fab8e25148127f5dec10210ac70b799d1c36f/Memcheck) (using dev shell from flake [here](https://gist.github.com/mcwitt/2a1497e53204addafef1cd239c3ca3b1)) and get the expected output.
