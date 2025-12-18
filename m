From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable tests
Date: Thu, 18 Dec 2025 12:41:30 +0000
Message-ID: <404902.c3670099066@nixpkgs.nixlore.dev>
In-Reply-To: <404902@nixpkgs.nixlore.dev>
References: <404902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404902#issuecomment-3670099066
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Euhm what does this actually do? we're still passing `tests=false` to meson.  So what is `doCheck = true` actually running?  (Context: This is giving linker errors on 259 )
