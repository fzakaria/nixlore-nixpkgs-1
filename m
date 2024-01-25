From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues with `cinny` and `cinny-desktop`
Date: Thu, 25 Jan 2024 23:49:58 +0000
Message-ID: <283756.c1911181951@nixpkgs.nixlore.dev>
In-Reply-To: <283756@nixpkgs.nixlore.dev>
References: <283756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283756#issuecomment-1911181951
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try one of

* `rm -rf ~/.config/*/{Default/GPUCache,GrShaderCache,ShaderCache}` (via https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1738128820)
* `--disable-gpu-shader-disk-cache` (via https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1724288981)
* `--use-gl=desktop` (via https://github.com/element-hq/element-web/issues/32158#issuecomment-1846833502)
* `--disable-gpu --in-process-gpu` (via https://github.com/element-hq/element-web/issues/32158#issuecomment-1612284909)

Please respond with results
