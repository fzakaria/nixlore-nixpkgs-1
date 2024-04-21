From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bookstack: conflicting types for appKeyFile
Date: Sun, 21 Apr 2024 01:59:38 +0000
Message-ID: <305566.c2067853289@nixpkgs.nixlore.dev>
In-Reply-To: <305566@nixpkgs.nixlore.dev>
References: <305566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305566#issuecomment-2067853289
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.types.path` includes any string that starts with `/`
