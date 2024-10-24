From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 01:55:33 +0000
Message-ID: <350817.c2434065504@nixpkgs.nixlore.dev>
In-Reply-To: <350817@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#issuecomment-2434065504
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my testing, it appears that no rebuilds of native packages are triggered by this. It solely affects cross-compilation.
