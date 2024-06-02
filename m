From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 2ship2harkinian
Date: Sun, 02 Jun 2024 19:20:17 +0000
Message-ID: <316326.c2143993484@nixpkgs.nixlore.dev>
In-Reply-To: <316326@nixpkgs.nixlore.dev>
References: <316326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316326#issuecomment-2143993484
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to reproduce this crash on Fedora 40. It's a slightly different traceback than building on NixOS, but involves the audio stack. Let's see what upstream thinks.
