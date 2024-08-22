From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_12_4: init at 12.4.0
Date: Thu, 22 Aug 2024 16:55:38 +0000
Message-ID: <335749.c2305224106@nixpkgs.nixlore.dev>
In-Reply-To: <335749@nixpkgs.nixlore.dev>
References: <335749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335749#issuecomment-2305224106
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk can we make ofborg happy?

Should be fixed now. The issue was that the CuDNN update was missing for sbsa and jetson. So there was no version that was compatible with CUDA 12.4.
