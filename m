From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/nvidia: relax conditions eager loading nvidia-uvm
Date: Sun, 13 Apr 2025 13:45:55 +0000
Message-ID: <398355.c2799959582@nixpkgs.nixlore.dev>
In-Reply-To: <398355@nixpkgs.nixlore.dev>
References: <398355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398355#issuecomment-2799959582
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that this has fixed my use case (with `mistral-rs`).
Let's hope it does not break any other use cases.
