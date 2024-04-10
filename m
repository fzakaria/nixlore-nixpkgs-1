From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: add renamed option missed in #291913
Date: Wed, 10 Apr 2024 20:30:55 +0000
Message-ID: <303186.r1992623320@nixpkgs.nixlore.dev>
In-Reply-To: <303186@nixpkgs.nixlore.dev>
References: <303186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303186#pullrequestreview-1992623320
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Here's the list of options under `services.xserver.displayManager` on `release-23.11`: 
[release-23.11-services.xserver.displayManager.txt](https://github.com/NixOS/nixpkgs/files/14937458/release-23.11-services.xserver.displayManager.txt)

Here's the list on master (prior to this PR): [master-services.xserver.displayManager.txt](https://github.com/NixOS/nixpkgs/files/14937462/master-services.xserver.displayManager.txt)

Diff:

```diff
 defaultSession
 desktopManagerHandlesLidAndPower
 extraSessionFilesPackages
 gdm
-hiddenUsers
 importedVariables
 job
 lightdm
 logToJournal
 sddm
 session
 sessionCommands
-sessionData
-sessionPackages
 setupCommands
 slim
 startx
 sx
```

This suggests that `hiddenUsers` is also needs this same treatment.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
