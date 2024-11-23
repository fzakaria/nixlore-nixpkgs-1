From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: 2.39.4 -> 2.40.2
Date: Sat, 23 Nov 2024 22:11:16 +0000
Message-ID: <333467.c2495669709@nixpkgs.nixlore.dev>
In-Reply-To: <333467@nixpkgs.nixlore.dev>
References: <333467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333467#issuecomment-2495669709
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be reasonable to apply the Darwin build fix https://github.com/util-linux/util-linux/pull/3013 as a patch until it gets merged upstream?

I've run a full system rebuild on my machine (NixOS) with this change, with no issues.

Is there anything else blocking moving forward with this update?
