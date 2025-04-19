From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: drop
Date: Sat, 19 Apr 2025 17:43:22 +0000
Message-ID: <398731.c2816799237@nixpkgs.nixlore.dev>
In-Reply-To: <398731@nixpkgs.nixlore.dev>
References: <398731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398731#issuecomment-2816799237
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The replacement can be found at https://github.com/AppImage/appimagetool

appimagetool might get confused with `appimageTools = callPackage ../build-support/appimage { };`
