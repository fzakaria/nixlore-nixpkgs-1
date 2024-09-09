From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Mon, 09 Sep 2024 18:04:59 +0000
Message-ID: <335482.c2338765844@nixpkgs.nixlore.dev>
In-Reply-To: <335482@nixpkgs.nixlore.dev>
References: <335482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335482#issuecomment-2338765844
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having looked at it, a lot of changes actually happened to cros_ec in 5.16. it would require some not so minor changes to make the module compatible with 5.15.

but that shouldn't block the update since the module was not compatible with  < 6.1 anw
