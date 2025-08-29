From: "Xnyle" <Xnyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Fri, 29 Aug 2025 12:47:21 +0000
Message-ID: <288037.c3236930127@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3236930127
X-GitHub-Login: Xnyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you're using the old approach of patched / shimed runtime then.

Which is if I understand it correctly  the legacy way of getting a device into the pod.
The CDI approach doesn't even need https://github.com/NixOS/nixpkgs/pull/284507 / virtualisation.containers.cdi.dynamic.nvidia.enable cause I did not enable that and it's still working?

> not sure if your way allows you to have multiple pods use the same gpu

Maybe someone with a deeper insight of the inner workings can shed more light on this.
From my understanding, all both approaches do is get a device (file) and the corresponding drivers into the pod namespace?
