From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobuoy: 0.56.14 -> 0.57.1
Date: Mon, 11 Dec 2023 19:16:52 +0000
Message-ID: <272983.c1850725642@nixpkgs.nixlore.dev>
In-Reply-To: <272983@nixpkgs.nixlore.dev>
References: <272983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272983#issuecomment-1850725642
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure if we can backport the minor version bump or only the patch? The [changelog](https://github.com/vmware-tanzu/sonobuoy/releases/tag/v0.57.0) isn't really helpful..
> 
> 
> 
> @wilsonehusin what's your opinion on this one?

I would follow what k8s / k3s backports are like, since internally Sonobuoy is (loosely) coupled with k8s API (via client-go)
