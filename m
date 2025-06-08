From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guileImportsCheckHook: init
Date: Sun, 08 Jun 2025 23:44:32 +0000
Message-ID: <415132.c2954335265@nixpkgs.nixlore.dev>
In-Reply-To: <415132@nixpkgs.nixlore.dev>
References: <415132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415132#issuecomment-2954335265
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, a couple of points:
* can you add documentation?
* can you migrate two packages (one with and one without `__structuredAttrs`) in this PR to use this hook as both a test and as examples?
