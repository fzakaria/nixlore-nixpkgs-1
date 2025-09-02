From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Tue, 02 Sep 2025 21:21:29 +0000
Message-ID: <288037.c3246824840@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3246824840
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>What is your log from the daemonset?

same for me, every few seconds it is logging device change, guess only diff is im on rke2 and not k3s

that pod in particular, is complaining no cuda is installed, the nvidia-smi container does not see the nvidia-smi in the path

running it manually using podman by speciftying gpu works, so yeah, no clue
