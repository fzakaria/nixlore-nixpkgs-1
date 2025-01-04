From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: make houdini run again
Date: Sat, 04 Jan 2025 11:50:37 +0000
Message-ID: <370461.c2571265113@nixpkgs.nixlore.dev>
In-Reply-To: <370461@nixpkgs.nixlore.dev>
References: <370461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370461#issuecomment-2571265113
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew `buildFHSEnv` use `runCommandLocal` to create the final (executable) derivation, I don't know how to add versionCheckHook into that.

Try to pass it as buildFHSEnv is mkDerivation. If it doesn't show the check version message then let it the way it is and let me know.
