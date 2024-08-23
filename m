From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] otel-desktop-viewer: fix build on darwin
Date: Fri, 23 Aug 2024 08:52:07 +0000
Message-ID: <336636.c2306618268@nixpkgs.nixlore.dev>
In-Reply-To: <336636@nixpkgs.nixlore.dev>
References: <336636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336636#issuecomment-2306618268
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @abl ! As it only happens on Darwin aarch64, I recommend to apply this patch only on this system. Can you please update your PR to restrict the application of this patch on Darwin aarch64 system even if does not have any effects on other systems.
I also recommend to make a pull request on the otel-desktop-viewer to push this change.
