From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_trenchbroom_2025.2_=E2=86=92_2025.3?=
Date: Mon, 20 Oct 2025 12:52:01 +0000
Message-ID: <418877.c3421934720@nixpkgs.nixlore.dev>
In-Reply-To: <418877@nixpkgs.nixlore.dev>
References: <418877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418877#issuecomment-3421934720
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a wrapper for the app image:

```nix
appimageTools.wrapType2 rec {
name = "TrenchBroom";
pname = name;
            src = "${fetchzip {
              url = "https://github.com/TrenchBroom/TrenchBroom/releases/download/${version}/TrenchBroom-Linux-x86_64-${version}-Release.zip";
              hash = "sha256-lv5DPpZhAV/xFxtcl7uqHShgWKRolY6SG8mhrR6955Y=";
            }}/TrenchBroom.AppImage";
            version = "v2025.3";
          }
```
