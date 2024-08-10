From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: do not leak cc.lib
Date: Sat, 10 Aug 2024 17:07:29 +0000
Message-ID: <333575.c2282212210@nixpkgs.nixlore.dev>
In-Reply-To: <333575@nixpkgs.nixlore.dev>
References: <333575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333575#issuecomment-2282212210
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I lack context for the `isArocc` guard

Arocc doesn't support many flags most C compilers support so there's guards to prevent those unsupported flags from being included.
