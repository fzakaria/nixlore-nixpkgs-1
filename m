From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/healthchecks: migration fails due to pydantic schema
Date: Thu, 08 May 2025 09:43:13 +0000
Message-ID: <401010.c2862425940@nixpkgs.nixlore.dev>
In-Reply-To: <401010@nixpkgs.nixlore.dev>
References: <401010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401010#issuecomment-2862425940
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Thanks for reporting and sorry for the delay. 

To fix this, we seemingly would need to upgrade pydantic-core to at least v2.33.1 (v2.33.0 on current master). I just asked the nixpkgs-python room if that's still feasible in terms of rebuilds for the upcoming release and opened a draft PR to see what that mean in terms of rebuilds first, before checking breakage.
