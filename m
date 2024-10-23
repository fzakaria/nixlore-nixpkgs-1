From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cannot no longer set `privateTmp = false;`
Date: Wed, 23 Oct 2024 12:32:47 +0000
Message-ID: <350598.c2432003586@nixpkgs.nixlore.dev>
In-Reply-To: <350598@nixpkgs.nixlore.dev>
References: <350598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350598#issuecomment-2432003586
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try removing `extraPackages`? It should still pick up Gamescope from $PATH.
