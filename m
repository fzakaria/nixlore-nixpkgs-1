From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Wed, 27 Mar 2024 18:38:44 +0000
Message-ID: <276937.c2023668471@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#issuecomment-2023668471
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note I've replaced the repeat use of pname with variables as well

That doesn't sound like an ideal practice, as `repo` is upstream's name for the thing, while `pname` is our internal packaging construct (even if they happen to match). I would just not-use `pname` at all here (other than setting its value) and be explicit.
