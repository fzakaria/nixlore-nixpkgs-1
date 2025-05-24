From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qimgv
Date: Sat, 24 May 2025 11:39:16 +0000
Message-ID: <383175.c2906787544@nixpkgs.nixlore.dev>
In-Reply-To: <383175@nixpkgs.nixlore.dev>
References: <383175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383175#issuecomment-2906787544
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling that something in opencv needs to be changed such that CUDA_TOOLKIT_ROOT_DIR is propagated to packages that depends on opencv (cc @basvandijk)

I do believe that qimgv should not set that setting, since it doesn't directly depend on cuda. 

Issue still present on nixpkgs revision 55d1f923c480dadce40f5231feb472e81b0bab48 (nixos-25.05)
