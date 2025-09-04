From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsign: init at 7.2
Date: Thu, 04 Sep 2025 21:25:43 +0000
Message-ID: <424990.c3255769720@nixpkgs.nixlore.dev>
In-Reply-To: <424990@nixpkgs.nixlore.dev>
References: <424990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424990#issuecomment-3255769720
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin platforms should be marked broken (with `meta.broken = stdenv.hostPlatform.isDarwin;`) for now and probably be fixed later.
