From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.12.0-3.24470.4 -> 4.13.0-3.24577.4
Date: Wed, 04 Dec 2024 18:06:15 +0000
Message-ID: <357963.c2518173551@nixpkgs.nixlore.dev>
In-Reply-To: <357963@nixpkgs.nixlore.dev>
References: <357963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357963#issuecomment-2518173551
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: ahh I think this is because // replaces keys, right? So we should add sdk_9 twice. First as the main SDK, second as the packages source.

Yeah, that's right.  Pulling packages in this way is a bit of a hack, but there's no helper to do it yet, and it's better than requiring the SDK itself.
