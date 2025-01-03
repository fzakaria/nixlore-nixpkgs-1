From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost-desktop: 5.9.0 -> 5.10.2; build from source
Date: Fri, 03 Jan 2025 08:54:07 +0000
Message-ID: <370210.rc1901579711@nixpkgs.nixlore.dev>
In-Reply-To: <370210.rc1900987200@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev> <370210.rc1900987200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210#discussion_r1901579711
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost-desktop/no-git.patch b/pkgs/by-name/ma/mattermost-desktop/no-git.patch
> @@ -0,0 +1,25 @@
> [...]
> +index 90d89c77..13d3917f 100644
> +--- a/webpack.config.base.js
> ++++ b/webpack.config.base.js
> +@@ -7,7 +7,7 @@ const path = require('path');
> +
> + const webpack = require('webpack');
> +
> +-const VERSION = childProcess.execSync('git rev-parse --short HEAD', {cwd: __dirname}).toString();

Sure, changed.
