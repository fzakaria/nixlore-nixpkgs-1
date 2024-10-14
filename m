From: "Balssh" <Balssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Mon, 14 Oct 2024 21:15:10 +0000
Message-ID: <348105.c2412355993@nixpkgs.nixlore.dev>
In-Reply-To: <348105@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#issuecomment-2412355993
X-GitHub-Login: Balssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @gepbird I updated slightly my PR. I cannot use cargoHash as in your suggested example because this plugin requires some git dependencies.
Anyhow, now when I run `nix-build -A vimPlugins.blink-cmp` I get this error and I'm a bit stuck with it:
```nix
while evaluating attribute 'postInstall' of derivation 'vimplugin-blink-cmp-2024-10-11'

 at /home/balssh/Projects/nixpkgs/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix:28:16:

   27|         __structuredAttrs = true;
   28|         inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
     |                ^
   29|

error: attribute 'name' missing
```

Couldn't find some proper examples/documentation on this. Thanks for any advices!
