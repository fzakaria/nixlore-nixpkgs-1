From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-24
Date: Thu, 28 Mar 2024 18:16:33 +0000
Message-ID: <298548.c2025834574@nixpkgs.nixlore.dev>
In-Reply-To: <298548@nixpkgs.nixlore.dev>
References: <298548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298548#issuecomment-2025834574
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] some packages (notably `lxc`) regressed with a weird reproducible permission error, without the expression getting updated at all
  * #300635
  * https://hydra.nixos.org/build/254069525/nixlog/1/tail
  * https://hydra.nixos.org/build/254162453/nixlog/2/tail
