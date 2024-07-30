From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Tue, 30 Jul 2024 07:33:42 +0000
Message-ID: <328258.c2257671896@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#issuecomment-2257671896
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So uh I'm not a vllm user, you probably know better: is there value in providing `python311Packages.vllm` but not `python3Packages.vllm`? I'm content to merge the PR (as is plus the `disabled = ...` attribute) since it's upstream who decided not to support 3.12
