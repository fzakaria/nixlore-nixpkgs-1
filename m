From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Mon, 30 Jun 2025 17:55:23 +0000
Message-ID: <406675.c3020189098@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3020189098
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying a new build without the "broken" check preventing using cudaCapabilities 12 and a patch for OpenCV on their `4.x` branch that [fixes the check for unsupported CUDA versions](https://github.com/opencv/opencv/commit/5200419ba5488328604f1366e9294bcc1bab0bc0)

Since these builds are long, I'll report back after if the build worked (which may mean some changes to `vllm/default.nix` and `opencv` are needed) and if I could use it on the 5090 successfully.
