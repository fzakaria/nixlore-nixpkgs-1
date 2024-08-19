From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Mon, 19 Aug 2024 08:11:11 +0000
Message-ID: <328544.c2295937989@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2295937989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW Another option is to use the plural `postInstallHooks`, as done in the `yarnConfigHook` commit at https://github.com/NixOS/nixpkgs/pull/335751 . See https://github.com/NixOS/nixpkgs/commit/28e5a20afbfeb2cd4c1e4249bebc89cd1b261de3 ( Hopefully this link won't die at some point).
