From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: fish plugin bang-bang
Date: Fri, 23 May 2025 07:08:32 +0000
Message-ID: <409901.c2903484824@nixpkgs.nixlore.dev>
In-Reply-To: <409901@nixpkgs.nixlore.dev>
References: <409901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409901#issuecomment-2903484824
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making it very awful experience to interact with nix everytime 😅. Well done in that regard!

I did try to search for the plugin but it seems [that the tool I used](https://github.com/peterldowns/nix-search-cli) limits answers to first X results and thus I thought it doesn't yet exist:

```sh
$ nix-search fishplugin
fishPlugins.z @ 0-unstable-2022-04-08
fishPlugins.z @ 0-unstable-2022-04-08
fishPlugins.nvm @ 2.2.17
fishPlugins.grc @ 0-unstable-2022-05-24
fishPlugins.fzf @ 0.16.6-unstable-2021-05-12
fishPlugins.nvm @ 2.2.17
fishPlugins.grc @ 0-unstable-2022-05-24
fishPlugins.fzf @ 0.16.6-unstable-2021-05-12
fishPlugins.tide @ 6.1.1
fishPlugins.pure @ 4.11.0
fishPlugins.fifc @ 0.1.1
fishPlugins.done @ 1.20.0
fishPlugins.bass @ 1.0-unstable-2021-02-18
fishPlugins.tide @ 6.1.1
fishPlugins.pure @ 4.11.0
fishPlugins.fifc @ 0.1.1
fishPlugins.done @ 1.19.3
fishPlugins.bass @ 1.0-unstable-2021-02-18
fishPlugins.spark @ 1.2.0
fishPlugins.macos @ 7.0.0
```

When I tried to specify it more it did find it:
```sh
$ nix-search fishplugins.bang
fishPlugins.bang-bang @ 0-unstable-2023-07-23
fishPlugins.bang-bang @ 0-unstable-2023-07-23
...
```

Sorry for wasting your time but a drop if kindness would not go into waste 🙇.
