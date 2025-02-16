From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 16 Feb 2025 00:26:02 +0000
Message-ID: <367695.c2661162421@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661162421
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pshirshov My `gzgz-rocm-update` branch is this current PR + a few NFC patches + a possible fix for you MIOpen failure.

If you're trying to build `llama-cpp` (`ollama` doesn't seem to need this, just `llama-cpp` needs this), you also need to apply the diff mentioned [here](https://github.com/LunNova/nixpkgs/pull/1#issuecomment-2614611525). I'm not sure yet whether this diff is worth including in this PR, but it is required to make `llama-cpp` build successfully.
