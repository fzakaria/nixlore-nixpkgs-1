From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder: fails to record
Date: Fri, 18 Oct 2024 22:42:39 +0000
Message-ID: <349648.c2423334765@nixpkgs.nixlore.dev>
In-Reply-To: <349648@nixpkgs.nixlore.dev>
References: <349648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349648#issuecomment-2423334765
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. In other distros the gpu-screen-recorder binary and gsr-kms-server binary are in the same directory. This error happens when they are not. Maybe this can be solved in the nix package, but I can make it fallback to PATH environment variable if not found there.
