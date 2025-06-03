From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.mkRenamedOptionModule: does not handle `mkForce` priority
Date: Tue, 03 Jun 2025 12:55:25 +0000
Message-ID: <369491.c2935108680@nixpkgs.nixlore.dev>
In-Reply-To: <369491@nixpkgs.nixlore.dev>
References: <369491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369491#issuecomment-2935108680
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can and should be fixed, by making the generated module perform introspection on the `options` module argument. It can do so in the expression it provides for `config`.

This reminds me a little of #96006 and the related issues with crossing submodule boundaries, however _this_ issue should hopefully be easier to solve 🤞
