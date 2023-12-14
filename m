From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian requires Electron 25 now EOL
Date: Thu, 14 Dec 2023 18:54:25 +0000
Message-ID: <273611.c1856409718@nixpkgs.nixlore.dev>
In-Reply-To: <273611@nixpkgs.nixlore.dev>
References: <273611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273611#issuecomment-1856409718
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `throwIf (versionOlder "1.4.16" obsidian.version)`

Doesn't that mean that 1.4.15 would throw to tell you to remove the snippet, while 1.4.17 would just be built with the old defect electron?

PS: My workaround was `nixpkgs.config.allowInsecurePackages` or how its called.
