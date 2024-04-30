From: "Wolfsauge" <Wolfsauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pynvml 11.5.0
Date: Tue, 30 Apr 2024 01:24:11 +0000
Message-ID: <293168.c2084073346@nixpkgs.nixlore.dev>
In-Reply-To: <293168@nixpkgs.nixlore.dev>
References: <293168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293168#issuecomment-2084073346
X-GitHub-Login: Wolfsauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to find time to look into this at some point relatively soon, but note that machine learning using 3.12 is probably not generally feasible in Nixpkgs yet (e.g. not all `torch` dependencies build).

That might be true. I am a user who cannot build nvitop on a recent CUDA 12.4 system. There aren't any other dependencies, that's a tool like nvtop or nvidia-smi, to see the load of a GPU. Thanks for investing the time and effort to make it work. CUDA 12.4 is being rolled out to cloud providers.
