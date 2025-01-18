From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdb, talloc, tevent, ldb: fix `pkgsLLVM` build
Date: Sat, 18 Jan 2025 22:01:17 +0000
Message-ID: <373264.r2560637710@nixpkgs.nixlore.dev>
In-Reply-To: <373264@nixpkgs.nixlore.dev>
References: <373264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373264#pullrequestreview-2560637710
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine for the most part, I think we should stick with the cases that https://github.com/RossComputerGuy/nixpkgs-llvm-ws?tab=readme-ov-file#version-script-causing-error-version-script-assignment-of-xxx-to-symbol-xx-failed-symbol-not-defined gives so that #365057 would apply better.
