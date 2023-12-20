From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Wed, 20 Dec 2023 16:35:54 +0000
Message-ID: <275638.c1864791382@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#issuecomment-1864791382
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried do understand what is happening in the `super-slicer` package. Should I be overriding `prusa-slicer` aswell for orca? Not sure my nix skills are up to this PR then, unless anyone can provide further instructions. 

You should be overriding `bambu-studio` in the same way that `super-slicer` overrides `prusa-slicer`.
