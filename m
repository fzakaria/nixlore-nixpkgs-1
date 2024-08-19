From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Mon, 19 Aug 2024 10:58:47 +0000
Message-ID: <335751.c2296296264@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#issuecomment-2296296264
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Editorconfig check is failing

Not really sure what to do there as it's failing due to an icon file

> Ofborg is also failing on insulator2

As said in the original comment, this is due to the `time` crate and unrelated to this PR

> because of newer rust version, I got an error when testing treedome. I can make a fix and a quick release, can the new release be in this PR?

Once the update for treedome is merged into master, you can run `nixpkgs-review pr 335751 --package treedome` and it will automatically merge this PR locally and build treedome. I'll probably end up rebasing on master when I make more changes though, so
