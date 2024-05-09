From: "Alipoodle" <Alipoodle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ytmdesktop
Date: Thu, 09 May 2024 12:31:25 +0000
Message-ID: <298748.c2102573092@nixpkgs.nixlore.dev>
In-Reply-To: <298748@nixpkgs.nixlore.dev>
References: <298748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298748#issuecomment-2102573092
X-GitHub-Login: Alipoodle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the work in helping maintain the package ❤️ 
and Thanks for the info regarding packaging.
With the usage of Electron Forge instead of Electron Builder, we've also changed how packaging works.

Stuff like: Flatpak and Snap editions exist, but sadly how Linux packages are existing builders which exist.
(electron-forge-maker-appimage)[https://www.npmjs.com/package/electron-forge-maker-appimage?activeTab=dependents] suggests there is also an App image builder 🤷  but it apperas to just be a basic proxy to Electron builder~

Otherwise building Linux Applications is a whole new thing for me, and given we've basically reset the entire codebase to fix a number of underlying issues, there's likely lots of bits which still need poking at again which didn't exist before.
