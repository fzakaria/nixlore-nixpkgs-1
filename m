From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sun, 17 Nov 2024 10:12:42 +0000
Message-ID: <354969.c2481143234@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2481143234
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for https://github.com/NixOS/nixpkgs/pull/354969#pullrequestreview-2430194747
> Looks good for nvidia (tested with cuda 12)
> 
> EDIT: tested cuda 11 which worked but required **gcc11** so we may want to address that in the stdenv (see Details)
> Details
> 
> EDIT: @kaleocheng I forced cuda 11 by using cudaPackages_11 and got the gcc errors and a failed build...but it may just be my system...

@mastoca  Did you add an overlay to override the `cudaPackages` in the ollama package? If that's the case, I'm not sure if it's necessary to debug it within this PR, might be better to address it in a separate issue.
