From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.memprof-limits: init at 0.2.1
Date: Mon, 10 Jun 2024 14:50:02 +0000
Message-ID: <318800.c2158575749@nixpkgs.nixlore.dev>
In-Reply-To: <318800@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800#issuecomment-2158575749
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it would be better if we introduced maximalOCamlVersion in buildDunePackage?

It sounds like a good idea. In particular, this would help avoiding silly mistakes such as swapping the arguments to `versionAtLeast`.
