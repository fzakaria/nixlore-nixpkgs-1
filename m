From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Thu, 05 Sep 2024 17:03:53 +0000
Message-ID: <339025.c2332232801@nixpkgs.nixlore.dev>
In-Reply-To: <339025@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#issuecomment-2332232801
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change might cause the GPU to stop working for users with an older Nvidia GPU.

What part of this change exactly? No defaults are being set here; it's only explicitly documenting the requirement of setting this option, as introduced in the above PR. The only change will be the error message when this option isn't set
