From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages_5.rocblas
Date: Mon, 08 Apr 2024 10:18:53 +0000
Message-ID: <302412.c2042378989@nixpkgs.nixlore.dev>
In-Reply-To: <302412@nixpkgs.nixlore.dev>
References: <302412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302412#issuecomment-2042378989
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have an open PR which I think should address this for ROCm 6.0 :
https://github.com/NixOS/nixpkgs/pull/298388

Could you also use ROCm 6.0 if we had that fix?
If not it would be helpful if you could explain a bit more about your use case, and why you are stuck on 5.7.

EDIT: thanks for opening this issue and sharing your workaround
