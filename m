From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Fri, 02 May 2025 01:39:32 +0000
Message-ID: <356477.c2846118200@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2846118200
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the intended way of enabling all locales with this? I was using `i18n.supportedLocales = [ "all" ];` before, which I believe still works, but prints out a deprecation warning. Changing it to `i18n.extraLocales = [ "all" ];` doesn't work because `aggregatedLocales` turns that into `"all/UTF-8"`.
