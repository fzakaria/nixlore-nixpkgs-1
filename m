From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cuda_nvcc: patch nvcc.profile
Date: Sat, 23 Dec 2023 13:17:06 +0000
Message-ID: <275922.c1868293048@nixpkgs.nixlore.dev>
In-Reply-To: <275922@nixpkgs.nixlore.dev>
References: <275922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275922#issuecomment-1868293048
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @samuela! I've a few more commits that move this into a separate hook and apply it to `cudatoolkit` in addition to `cuda_nvcc` but they're not ready so I'll just merge this so the CI picks this up and we start testing
