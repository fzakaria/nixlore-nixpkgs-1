From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: make houdini run again
Date: Sat, 04 Jan 2025 02:29:58 +0000
Message-ID: <370461.c2570013046@nixpkgs.nixlore.dev>
In-Reply-To: <370461@nixpkgs.nixlore.dev>
References: <370461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370461#issuecomment-2570013046
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew `buildFHSEnv` use `runCommandLocal` to create the final (executable) derivation, I don't know how to add versionCheckHook into that.
