From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Thu, 03 Oct 2024 09:00:56 +0000
Message-ID: <345558.c2390890360@nixpkgs.nixlore.dev>
In-Reply-To: <345558@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#issuecomment-2390890360
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, we have faketty for the same purpose: [dtolnay/faketty](https://github.com/dtolnay/faketty)

Ah, this is awesome! Thank you! And it's Memory Safe (trademark) :laughing: 

So the existence of `faketty` makes `stdoutisatty` a lot less relevant... Nonetheless, I have addressed the issues with the packaging in case people are still interested in having it in nixpkgs.
