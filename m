From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Thu, 15 Jan 2026 16:04:08 +0000
Message-ID: <384689.c3755587989@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#issuecomment-3755587989
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I don't have more knowledge than just copying from another module and seeing that it works for me and that some distros say that you should avoid setting these env vars. Thankfully, `mkForce ""` also works, so it's whatever. I don't wanna dive into maintaining my own Nixpkgs...just yet...
