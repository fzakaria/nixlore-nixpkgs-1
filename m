From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix build hash, add versionCheckHook
Date: Fri, 14 Mar 2025 20:26:14 +0000
Message-ID: <389854.c2725680934@nixpkgs.nixlore.dev>
In-Reply-To: <389854@nixpkgs.nixlore.dev>
References: <389854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389854#issuecomment-2725680934
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice catch. Could add [`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) as well

Ah nice, the problem is that being an SO file I cannot run it to check the version
