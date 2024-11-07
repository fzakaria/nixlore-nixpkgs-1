From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libffi: init at 35
Date: Thu, 07 Nov 2024 01:50:08 +0000
Message-ID: <354108.c2461151719@nixpkgs.nixlore.dev>
In-Reply-To: <354108@nixpkgs.nixlore.dev>
References: <354108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354108#issuecomment-2461151719
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably have a hash for the Xcode project in case the build of the trampoline diverges, right?

It’s only one file. What would diverge? Note that the addition to `fficonfig.h` isn’t based on the Xcode project. It’s derived from `fficonfig_arm64.h`.
