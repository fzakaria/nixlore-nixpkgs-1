From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: set -Dintel-xe-kmd=enabled
Date: Thu, 21 Mar 2024 19:08:38 +0000
Message-ID: <297343.c2013373816@nixpkgs.nixlore.dev>
In-Reply-To: <297343@nixpkgs.nixlore.dev>
References: <297343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297343#issuecomment-2013373816
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think the risk here is pretty low since you'd have to opt in to using the new Xe kernel module to be able to test this. Currently if you use the new module with nixpkgs' mesa you get no hardware accel.

I don't feel strongly about this, waiting for 24.1 would be fine too.

edit: I suggested trying hardware.opengl.package in the linked ticket to avoid rebuilding everything, since this flag shouldn't cause an ABI incompatibility. If that works I'll close this.
