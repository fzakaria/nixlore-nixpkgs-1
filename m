From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Tue, 25 Jun 2024 02:53:53 +0000
Message-ID: <317242.rc1651914412@nixpkgs.nixlore.dev>
In-Reply-To: <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1651914412
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/app.js b/pkgs/by-name/an/antimatter-dimensions/app.js
> @@ -0,0 +1,14 @@
> +const { app, BrowserWindow } = require('electron');

It makes sense to use a more lightweight library such as https://www.npmjs.com/package/webview-nodejs or https://github.com/tr1ckydev/webview-bun
