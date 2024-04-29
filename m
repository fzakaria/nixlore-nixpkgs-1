From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] testers.hasPkgConfigModules: add optional version check
Date: Mon, 29 Apr 2024 16:49:30 +0000
Message-ID: <307770.c2083207728@nixpkgs.nixlore.dev>
In-Reply-To: <307770@nixpkgs.nixlore.dev>
References: <307770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307770#issuecomment-2083207728
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I made the check part of `testers.hasPkgConfigModules` instead, and updated the example in the nixpkgs documentation to use that rather than `testMetaPkgConfig`.  Any thoughts on this?

In principle, I guess the test could be made part of `testMetaPkgConfig`, using a passthru attribute on the drv to control whether to enforce consistency of version numbers.  That seems uglier though, both in terms of API and efficiency.
