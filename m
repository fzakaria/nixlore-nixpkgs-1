From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add extraArgs option
Date: Thu, 10 Jul 2025 23:38:04 +0000
Message-ID: <423934.c3059541115@nixpkgs.nixlore.dev>
In-Reply-To: <423934@nixpkgs.nixlore.dev>
References: <423934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423934#issuecomment-3059541115
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think is good to have this escape hatch, do you miss any specific option that we could add as well?

So far we only use `--driver-root`, which I've only seen useful for the Jetson use case, though I can't think of a reason we wouldn't want to allow users to also specify arbitrary args (such as debug/verbose flags).
