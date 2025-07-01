From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging browser extensions?
Date: Tue, 01 Jul 2025 15:06:25 +0000
Message-ID: <421408.c3024440482@nixpkgs.nixlore.dev>
In-Reply-To: <421408@nixpkgs.nixlore.dev>
References: <421408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421408#issuecomment-3024440482
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh right, this was added to the home-manager module this year I think
```nix
programs.firefox.profiles.<name>.extensions.settings = {
  # Example with uBlock origin's extensionID
  "uBlock0@raymondhill.net".settings = {
    selectedFilterLists = [
      "ublock-filters"
      "ublock-badware"
      "ublock-privacy"
      "ublock-unbreak"
      "ublock-quick-fixes"
    ];
  };
};
```
