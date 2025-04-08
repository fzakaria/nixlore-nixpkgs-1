From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cudaPackages.nvcpp and NVidia's HPC SDK
Date: Tue, 08 Apr 2025 10:26:07 +0000
Message-ID: <295654.c2785971077@nixpkgs.nixlore.dev>
In-Reply-To: <295654@nixpkgs.nixlore.dev>
References: <295654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295654#issuecomment-2785971077
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce Sorry for my bailing on this issue. I have been busy working on my paper lately (not related to nix), so I have not had time to continue the packaging work.

Right now, I use the NVIDIA HPC SDK to compile VASP, and the VASP has been running fine on both my laptop and a cluster for a few months. But there is still a lot to do before it is ready for nixpkgs. For example, there are many compiler warnings (mostly because `nvfortran` doesn’t recognize some flags that `gfortran` does).

I have currently packaged it directly in my NixOS config, which is very tied to my personal setup and probably too messy or heavy for others to use easily. I will try to split it into a separate overlay soon — maybe this weekend — so others can test it more easily. After some feedback and when I have more time, I will work on getting it into nixpkgs properly.
