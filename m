From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-oc: Failed to initialize NVML: LibloadingError(DlOpen { desc: "libnvidia-ml.so: cannot open shared object file: No such file or directory" })
Date: Thu, 06 Feb 2025 07:27:30 +0000
Message-ID: <379776.c2639032768@nixpkgs.nixlore.dev>
In-Reply-To: <379776@nixpkgs.nixlore.dev>
References: <379776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379776#issuecomment-2639032768
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/377684 there's a pr addressing the issue, could you test it using a flake and let me know if it works, I don't use nvidia.
