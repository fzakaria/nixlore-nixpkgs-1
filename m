From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: build with UI
Date: Thu, 17 Apr 2025 21:10:12 +0000
Message-ID: <399473.c2814028535@nixpkgs.nixlore.dev>
In-Reply-To: <399473@nixpkgs.nixlore.dev>
References: <399473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399473#issuecomment-2814028535
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR would be appreciated.

I imagine the problem with making it an option, if the option affects the build, it is going to stop the build from being cached if you use the non-default option. Unless I have missed something here(?).

However you can disable it at runtime if required, so I can't see any great need to disable it at compile time. Might be better to support enabling/disabling in the module config. See https://github.com/NixOS/nixpkgs/pull/394995 concerning an attempt to get the module in nixpkgs.
