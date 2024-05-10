From: "dvtkrlbs" <dvtkrlbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Fri, 10 May 2024 16:46:59 +0000
Message-ID: <284857.c2104922145@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-2104922145
X-GitHub-Login: dvtkrlbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on the rust-rover remote server it fails with the following error. clion works
```
IDE config directory: /home/dvtkrlbs/.config/JetBrains/RemoteDev-RR/_home_dvtkrlbs_DEV_rustpreter
IDE system directory: /home/dvtkrlbs/.cache/JetBrains/RemoteDev-RR/_home_dvtkrlbs_DEV_rustpreter
mv: replace '/home/dvtkrlbs/.cache/JetBrains/RemoteDev-RR/_home_dvtkrlbs_DEV_rustpreter/pid.19888.temp.vmoptions', overriding mode 0444 (r--r--r--)? y
Enable JDK auto-detection and project SDK setup by default. Set REMOTE_DEV_JDK_DETECTION=false to disable.
Is running inside Docker container: 0
/nix/store/pd5ls3bfqphpiiv09piics9xnbn8l5av-rust-rover-2023.3-EAP/rust-rover/plugins/remote-dev-server/bin/launcher.sh: line 581: FONTS_CONFIGURATION_SOURCE_PATH: unbound variable
```
