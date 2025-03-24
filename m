From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freerdp: drop freerdp 2.x, move to by-name
Date: Mon, 24 Mar 2025 16:02:03 +0000
Message-ID: <392754.c2748638221@nixpkgs.nixlore.dev>
In-Reply-To: <392754@nixpkgs.nixlore.dev>
References: <392754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392754#issuecomment-2748638221
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also an argument to be made to build freerdp against sdl3, but that is an actual functionality change. CI should say zero rebuilds on this, the sdl dependency bump will come in yet another followup.
