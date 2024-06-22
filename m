From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter323` does not actually provide the beta version
Date: Sat, 22 Jun 2024 17:23:10 +0000
Message-ID: <321798.c2184115804@nixpkgs.nixlore.dev>
In-Reply-To: <321798@nixpkgs.nixlore.dev>
References: <321798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321798#issuecomment-2184115804
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flutter319` results in something similar...

```
❯ flutter --version
Flutter 3.22.2 • channel stable • https://github.com/flutter/flutter.git
Framework • revision nixpkgs000 () • 1970-01-01 00:00:00
Engine • revision edd8546116
Tools • Dart 3.4.3 • DevTools 2.34.3
```

```
❯ dart --version
Dart SDK version: 3.3.2 (stable) (Tue Mar 19 20:44:48 2024 +0000) on "linux_x64"
```

 I am starting to believe the problem might be on my side. I am not a Nix expert, do you have some commands I can run to troubleshoot this further?
