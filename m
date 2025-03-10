From: "YikeZhou" <YikeZhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: circt: incompatible with cmake `find_package`
Date: Mon, 10 Mar 2025 02:28:34 +0000
Message-ID: <388175.c2709276820@nixpkgs.nixlore.dev>
In-Reply-To: <388175@nixpkgs.nixlore.dev>
References: <388175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388175#issuecomment-2709276820
X-GitHub-Login: YikeZhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone,

Thank you for your quick and helpful responses! @pineapplehunter I tried the following CMake commands, and this patch works smoothly.
```cmake
find_package(CIRCT REQUIRED CONFIG)
include_directories(${CIRCT_INCLUDE_DIRS})
```
