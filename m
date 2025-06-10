From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: fix QR code scanning
Date: Tue, 10 Jun 2025 10:09:20 +0000
Message-ID: <415533.c2958514803@nixpkgs.nixlore.dev>
In-Reply-To: <415533@nixpkgs.nixlore.dev>
References: <415533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415533#issuecomment-2958514803
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there is this strange warning:

```
[30:48:40.204729421] [436865]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
[30:48:40.204886276] [436865]  INFO Camera camera_manager.cpp:326 libcamera v0.5.0
```
