From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Tue, 08 Sep 2026 06:22:18 +0000
Message-ID: <403243.c5580274070@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#issuecomment-5580274070
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I suggested is to make this package to ship both binary releases of Telegram desktop for GNU/Linux and Darwin.

While this is certainly feasible, I would rather not do it. First, I don't think it make much sense to co-mingles two distinct software (totally different codebases) in one package. Second, there is precedent in shipping `darwin`-only binary packages, e.g. `whatsapp-for-mac`. Linux users would use `whatsapp-electron`. It's perfectly parallel to the Telegram situation.
