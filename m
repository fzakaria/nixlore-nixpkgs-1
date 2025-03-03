From: "Arcohol" <Arcohol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: 2025.3 fails to build
Date: Mon, 03 Mar 2025 21:43:30 +0000
Message-ID: <385996.c2695626602@nixpkgs.nixlore.dev>
In-Reply-To: <385996@nixpkgs.nixlore.dev>
References: <385996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385996#issuecomment-2695626602
X-GitHub-Login: Arcohol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> Interestingly, if I checkout tag 2025.4 manually, this is the output of `git submodule status --recursive`:
> 

You'll need `git submodule update`, [as far as I understand](https://git-scm.com/docs/git-submodule), to match what the superproject expects (checking out the expected commit).
