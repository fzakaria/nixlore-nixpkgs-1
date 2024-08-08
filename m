From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 01:14:10 +0000
Message-ID: <324911.c2274701920@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274701920
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also in general we should have higher standard than just passing shellcheck it's detection rate is not very high, so the scripts should be brainstormed during review and adjusted as needs be.

By all means, please hammer this code! This script runs as root on other people's computers, and I don't need blood on my hands after it accidentally `rm -rf /*` someone's production machine.
