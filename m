From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove test-pkgs, buildPackages, and buildFreebsd from excluded-attrnames-at-any-depth
Date: Thu, 07 Nov 2024 15:17:18 +0000
Message-ID: <324696.c2462500062@nixpkgs.nixlore.dev>
In-Reply-To: <324696@nixpkgs.nixlore.dev>
References: <324696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324696#issuecomment-2462500062
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR immediately accepted and merged. I bet you're on Darwin. All my testing (and the CI checks) are on x86_64-linux, and I've noticed that these tests are incredibly sensitive to which system they're evaluated for.
