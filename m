From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbird: unbreak `netbird-ui` build
Date: Wed, 19 Mar 2025 21:42:26 +0000
Message-ID: <390989.c2738208653@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989#issuecomment-2738208653
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't, the issue is only caused by the HTTP request that `netbird-ui` is trying to do when checking for the version in `versionCheckHook`. I successfully used `finalAttrs.meta.mainProgram` since I disabled that test and everything works perfectly.

Glad to hear that!
