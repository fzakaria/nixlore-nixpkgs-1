From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Fri, 17 May 2024 07:08:09 +0000
Message-ID: <304951.c2116895627@nixpkgs.nixlore.dev>
In-Reply-To: <304951@nixpkgs.nixlore.dev>
References: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951#issuecomment-2116895627
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was enjoying @GenericNerdyUsername's implementation from #244500 too and now have the same issue with:

```nix
  environment.systemPackages = with pkgs; [
    (jetbrains.plugins.addPlugins jetbrains.phpstorm [ "github-copilot" ])
    # jetbrains.clion
    (jetbrains.plugins.addPlugins jetbrains.clion [ "github-copilot" ])
    # jetbrains.goland
    (jetbrains.plugins.addPlugins jetbrains.goland [ "github-copilot" ])
  ];
```

I'll test the PR https://github.com/NixOS/nixpkgs/pull/309011!
