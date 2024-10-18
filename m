From: "jr1221" <jr1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat with CUDA is broken
Date: Fri, 18 Oct 2024 20:42:51 +0000
Message-ID: <310234.c2423203861@nixpkgs.nixlore.dev>
In-Reply-To: <310234@nixpkgs.nixlore.dev>
References: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234#issuecomment-2423203861
X-GitHub-Login: jr1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a reminder, the fix is to add `${getLib cuda_cudart}/lib` to DT_RUNPATH.
> 
> RE: "revert getOutput" The change was reintroduced in #323056

If you dont mind me asking where should that be placed in the hashcat `default.nix` file?  Is it an additon to the wrapper?
