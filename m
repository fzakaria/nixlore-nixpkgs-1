From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-04-30 -> 8.2-unstable-2024-06-13
Date: Mon, 17 Jun 2024 01:52:28 +0000
Message-ID: <316783.c2172028558@nixpkgs.nixlore.dev>
In-Reply-To: <316783@nixpkgs.nixlore.dev>
References: <316783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316783#issuecomment-2172028558
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor shouldn't this be `0-unstable-x.x.x` instead for Auto Updater work correctly? 
Also, versioning schema was last used 4 years ago, but repo is still actively being maintained, so I think it should be redundant.

```
  passthru.updateScript = unstableGitUpdater {
    branch = "next";
    hardcodeZeroVersion = true;
  };
```
I also found this package: https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/libraries/cegui/default.nix for the reference.
