From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmInstallHook: extract nodejsInstall{Manuals,Executables}
Date: Tue, 27 Aug 2024 16:44:17 +0000
Message-ID: <336644.c2313053509@nixpkgs.nixlore.dev>
In-Reply-To: <336644@nixpkgs.nixlore.dev>
References: <336644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336644#issuecomment-2313053509
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a chance you'd be able to run a `nixpkgs-review`? Even for a few selected packages we see in [ofborg's report](https://gist.github.com/GrahamcOfBorg/9eb0e8c02968857150f28764fb43aa35).

92 packages built:
ansible-language-server antora ares-cli ariang arrpc assemblyscript auto-changelog azurite balanceofsatoshis bibtex-tidy bitwarden-cli bitwarden-directory-connector-cli blade-formatter carbon-now-cli carto castnow clean-css-cli clever-tools clubhouse-cli coffeescript commafeed configurable-http-proxy coolercontrol.coolercontrol-ui-data cordova create-react-app cz-cli db-rest degit djot-js dl-librescore docker-compose-language-service dockerfile-language-server-nodejs doctoc dot-language-server dotenvx eask ejs elmPackages.elm-test emmet-language-server emmet-ls emscripten eslint_d filebrowser firebase-tools fixjson flood flood-for-transmission fx-cast-bridge gamja gaugePlugins.js get-google-fonts git-run github-copilot-cli gitlab-ci-local glasskube google-clasp gqlint graphite-cli graphqurl gtop haste-server hexo-cli home-assistant-custom-lovelace-modules.android-tv-card home-assistant-custom-lovelace-modules.apexcharts-card home-assistant-custom-lovelace-modules.card-mod home-assistant-custom-lovelace-modules.decluttering-card home-assistant-custom-lovelace-modules.lg-webos-remote-control home-assistant-custom-lovelace-modules.mini-graph-card homepage-dashboard hred hsd html-minifier htmlhint http-server hueadm husky hyperpotamus igir immich-cli inshellisense jake karma-runner mailsy mapscii mirakurun mongosh node-glob nodejsInstallExecutables nodejsInstallManuals npm-check-updates purescm titanium-alloy

Pretty much all packages create an executable, `mirakurun` was my reference for a package that contained manuals.
