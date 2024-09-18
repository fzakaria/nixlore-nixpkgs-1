From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnInstallHook: fix temporary directory location
Date: Wed, 18 Sep 2024 05:59:46 +0000
Message-ID: <342608.c2357570785@nixpkgs.nixlore.dev>
In-Reply-To: <342608@nixpkgs.nixlore.dev>
References: <342608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342608#issuecomment-2357570785
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that the patch indeed makes the `node_modules` dir not get polluted by the temporary directory.
