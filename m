From: "CodeRadu" <CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Thu, 20 Feb 2025 19:47:55 +0000
Message-ID: <381255.c2672522832@nixpkgs.nixlore.dev>
In-Reply-To: <381255@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#issuecomment-2672522832
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pbek, `ufbt` is meant to build applications, not the firmware itself. If you want to test it, you should run `ufbt` in the `usb_hid_autofire` directory to build that app.
