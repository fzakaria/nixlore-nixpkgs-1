From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFirefox: unpin ffmpeg version
Date: Tue, 21 Nov 2023 23:33:30 +0000
Message-ID: <269038.c1821861124@nixpkgs.nixlore.dev>
In-Reply-To: <269038@nixpkgs.nixlore.dev>
References: <269038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269038#issuecomment-1821861124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit message should read `buildMozillaMach: unpin ffmpeg version`, since this the builder for various consumers, as you can see from your nixpkgs-review.

I'm sorry, this was wrong. You're touching the wrapper, not `buildMozillaMach`, the attribute is therefore `wrapFirefox`.
