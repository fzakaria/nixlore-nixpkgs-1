From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Mon, 23 Jun 2025 09:41:44 +0000
Message-ID: <418799.c2995705213@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-2995705213
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, thanks for doing this investigation. At a workaround, I don't suppose you'd be able to check what directory is used/created in old installs that makes it work (presuming that this is the crucial difference). For my own selfish use case at least I wouldn't mind a temporary hacky workaround just to get things working 😅.
