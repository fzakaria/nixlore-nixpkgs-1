From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Sat, 21 Jun 2025 22:34:45 +0000
Message-ID: <327999.c2993800773@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-2993800773
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I have to add the LD_LIBRARY_PATH thing into the environment variables for ollama, it doesn't search detect the libraries otherwise, it searches in

`time=2025-06-21T17:32:07.225-05:00 level=DEBUG source=gpu.go:525 msg="gpu library search" globs="[/nix/store/rs502f7mfw9lph7mjdnnlm5cwgj6br0v-ollama-0.9.1/lib/ollama/libze_intel_gpu.so* /etc/sane-libs/libze_intel_gpu.so* /nix/store/zkf2by751khwdihlia1ygw3r4iasagns-pipewire-1.4.5-jack/lib/libze_intel_gpu.so* /usr/lib/x86_64-linux-gnu/libze_intel_gpu.so* /usr/lib*/libze_intel_gpu.so*]"
`
