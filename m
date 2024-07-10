From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdevil: build with ddcutil support
Date: Wed, 10 Jul 2024 05:56:18 +0000
Message-ID: <325966.c2219622357@nixpkgs.nixlore.dev>
In-Reply-To: <325966@nixpkgs.nixlore.dev>
References: <325966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325966#issuecomment-2219622357
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's not the issue. The issue is that ddcutil, and DDC/CI in general, provides no way to enumerate devices, and has to blindly poke I2C buses and hope the right thing is on the other end, which can severely confuse other I2C hardware.
