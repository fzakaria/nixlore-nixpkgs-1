From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Fri, 02 May 2025 07:37:05 +0000
Message-ID: <356477.c2846567150@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2846567150
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MithicSpirit 
Good catch, I've opened a PR to address this here: https://github.com/NixOS/nixpkgs/pull/403567.
You should now be able to do `i18n.extraLocales = "all"`. But `i18n.supportedLocales = [ "all" ]` won't trigger a warning anymore, so you can continue to use it.
Let me know if the solution works out for you.
