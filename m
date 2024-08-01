From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop hibernates with lid closed even when `lidSwitchExternalPower = "ignore"` on unstable
Date: Thu, 01 Aug 2024 21:55:15 +0000
Message-ID: <331602.c2264078815@nixpkgs.nixlore.dev>
In-Reply-To: <331602@nixpkgs.nixlore.dev>
References: <331602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331602#issuecomment-2264078815
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tried 52ec9ac3b123 yet but works for me with 1d9c2c9b3e71b9ee663d11c5d298727dace8d374 and `services.logind.lidSwitch`. Not using SSH though, and not rebooting with the lid closed.
