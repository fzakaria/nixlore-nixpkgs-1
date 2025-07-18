From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: "http://127.0.0.1:43799/completion": EOF
Date: Fri, 18 Jul 2025 14:26:29 +0000
Message-ID: <420687.c3089664147@nixpkgs.nixlore.dev>
In-Reply-To: <420687@nixpkgs.nixlore.dev>
References: <420687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420687#issuecomment-3089664147
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: this might be a case of #421775 — @nPrevail could you please check if the proposed fix works? Just be sure to swap out the CUDA_ARCHITECTURE with a non-period-delimited version of the Compute Capability of your GPU as per one of these tables: https://developer.nvidia.com/cuda-legacy-gpus or https://developer.nvidia.com/cuda-gpus

You attached only the last 1000 lines of the log, which unfortunately doesn't contain the top messages outputted by CUDA, so I cannot diagnose if your issue is the same as mine, but I've managed to mitigate it.
