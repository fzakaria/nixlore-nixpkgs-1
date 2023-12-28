From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: assert that only one of the *Support arguments is true
Date: Thu, 28 Dec 2023 20:53:08 +0000
Message-ID: <275807.c1871482560@nixpkgs.nixlore.dev>
In-Reply-To: <275807@nixpkgs.nixlore.dev>
References: <275807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275807#issuecomment-1871482560
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should work. It would also make it so no overlays are needed to use the package with ROCM or CUDA.
