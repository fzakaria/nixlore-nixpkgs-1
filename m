From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `system.etc.overlay` doesn't create /etc/NIXOS file
Date: Mon, 16 Sep 2024 10:14:55 +0000
Message-ID: <341453.c2352512376@nixpkgs.nixlore.dev>
In-Reply-To: <341453@nixpkgs.nixlore.dev>
References: <341453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341453#issuecomment-2352512376
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably just set it via `environment.etc`, right? I don't see a reason why we couldn't.
