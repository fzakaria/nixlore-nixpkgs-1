From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 - Copy within Qemu/KVM guest not transfered to host clipboard
Date: Sun, 25 Aug 2024 09:25:08 +0000
Message-ID: <337207.c2308749061@nixpkgs.nixlore.dev>
In-Reply-To: <337207@nixpkgs.nixlore.dev>
References: <337207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337207#issuecomment-2308749061
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're probably using the Wayland session, which the QEMU tools don't work with. Use the X11 session.
