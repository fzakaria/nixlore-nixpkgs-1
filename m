From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 20:05:54 +0000
Message-ID: <281576.rc1457926836@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457602266@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457602266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457926836
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh

(Although, if that's the issue, I must say `autoPatchelfHook` does way worse on this front :stuck_out_tongue: https://github.com/NixOS/nixpkgs/blob/68d14ba2a5c54ed931222079380f96de82489895/pkgs/build-support/setup-hooks/auto-patchelf.sh#L102)
