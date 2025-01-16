From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc
Date: Thu, 16 Jan 2025 20:14:59 +0000
Message-ID: <369527.c2596808453@nixpkgs.nixlore.dev>
In-Reply-To: <369527@nixpkgs.nixlore.dev>
References: <369527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369527#issuecomment-2596808453
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I do not know if there's any other reason for them to be only passed when the c compiler is clang.

looks to be because of...macos? https://github.com/NixOS/nixpkgs/pull/315922
