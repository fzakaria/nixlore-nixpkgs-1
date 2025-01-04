From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: make houdini run again
Date: Sat, 04 Jan 2025 01:57:54 +0000
Message-ID: <370461.c2570000021@nixpkgs.nixlore.dev>
In-Reply-To: <370461@nixpkgs.nixlore.dev>
References: <370461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370461#issuecomment-2570000021
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to add `versionCheckHook` to `buildFHSEnv`, can you give a rough example?

I never tried tbh. If buildFHSEnv passthru the arguments to mkDerivation somehow it would be basically the same as it's done everywhere else.
