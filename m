From: "AminBhst" <AminBhst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brisk: init at 2.3.0
Date: Fri, 30 May 2025 19:03:06 +0000
Message-ID: <367627.c2923244545@nixpkgs.nixlore.dev>
In-Reply-To: <367627@nixpkgs.nixlore.dev>
References: <367627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367627#issuecomment-2923244545
X-GitHub-Login: AminBhst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to build the project using a --dart-define flag?
Something like:
```bash
flutter build linux --release --dart-define=BUILD_METHOD=nix
```
This would help me identify if the app is built for nix to disable automatic updates and prompt the user to use nix to update the app.
