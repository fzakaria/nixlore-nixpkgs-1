From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Fri, 13 Jun 2025 19:50:24 +0000
Message-ID: <415090.c2971498530@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#issuecomment-2971498530
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly this just feels wrong? Maybe we should just default priority to 0, and disallow collisions? At least that way the end users will hopefully be forced to choose.
