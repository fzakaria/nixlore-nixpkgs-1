From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Wed, 02 Oct 2024 23:21:28 +0000
Message-ID: <346018.c2389969052@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2389969052
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to the automation I think it is better to keep all lts versions but only build on hydra/cache and actively expect to maintain latest stable + latest lts on all kernel variants.
