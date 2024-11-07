From: "liaowang11" <liaowang11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: use makeBinaryWrapper to wrap kitty executable
Date: Thu, 07 Nov 2024 13:40:55 +0000
Message-ID: <352795.c2462270142@nixpkgs.nixlore.dev>
In-Reply-To: <352795@nixpkgs.nixlore.dev>
References: <352795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352795#issuecomment-2462270142
X-GitHub-Login: liaowang11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @liaowang11 Do the tests pass without disabling the sandbox on aarch64-darwin? See #353489.

No, build fails recently with sandbox on aarch64-darwin. Seems to be related to recently re-enabled tests in https://github.com/NixOS/nixpkgs/commit/4ff48958a2ecea05f8214350a85d1a56bc1152ef.
