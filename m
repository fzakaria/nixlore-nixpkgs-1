From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix build for macOS
Date: Mon, 09 Dec 2024 18:54:37 +0000
Message-ID: <363327.c2529099784@nixpkgs.nixlore.dev>
In-Reply-To: <363327@nixpkgs.nixlore.dev>
References: <363327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363327#issuecomment-2529099784
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But why did it ever work on x86_64-darwin? 🤔

[Seems it doesn't anymore](https://logs.ofborg.org/?key=nixos/nixpkgs.363327&attempt_id=367923d4-44dc-429a-bd7d-85c2919b1e63)

My guess is that is the .app bundle is actually in `$out/${appname}.app` rather than `mv $out/bin/${appname}.app`
