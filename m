From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim-language-server on darwin
Date: Tue, 27 Aug 2024 15:35:14 +0000
Message-ID: <337666.c2312897352@nixpkgs.nixlore.dev>
In-Reply-To: <337666@nixpkgs.nixlore.dev>
References: <337666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337666#issuecomment-2312897352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm peculiar... It doesn't fail on Hydra:

https://hydra.nixos.org/build/265958657

I've seen these `/dev/fd` related errors on Darwin platforms somewhere else and I don't remember where. Do you know exactly which commit of Nixpkgs are you using?
