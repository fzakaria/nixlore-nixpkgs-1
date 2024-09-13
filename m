From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Fri, 13 Sep 2024 14:13:16 +0000
Message-ID: <339025.c2349062488@nixpkgs.nixlore.dev>
In-Reply-To: <339025@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#issuecomment-2349062488
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but with this change it will just default to `open` which may break systems with older GPUs.

No, there is an assertion that tests `cfg.open != null`
