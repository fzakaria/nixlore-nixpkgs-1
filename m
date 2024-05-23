From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add darwin support
Date: Thu, 23 May 2024 19:16:09 +0000
Message-ID: <313797.c2127862456@nixpkgs.nixlore.dev>
In-Reply-To: <313797@nixpkgs.nixlore.dev>
References: <313797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313797#issuecomment-2127862456
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uncenter do you have `sandbox = true` set in nix.conf? my best guess here is that it can see you have some code signing certs available on your machine but nix can't access them during the build; other than that i'm not sure what's going on

ofborg for example builds this just fine: https://logs.ofborg.org/?key=nixos/nixpkgs.313797&attempt_id=a85c9296-0aea-499e-97e2-df30a2959a87
