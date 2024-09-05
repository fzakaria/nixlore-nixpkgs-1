From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Thu, 05 Sep 2024 15:23:06 +0000
Message-ID: <339025.c2332002930@nixpkgs.nixlore.dev>
In-Reply-To: <339025@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#issuecomment-2332002930
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are some implications to this change that need to be considered. Nvidia does not recommend and does not support (?) GPUs prior to Turing with the open drivers. This change might cause the GPU to stop working for users with an older Nvidia GPU.
