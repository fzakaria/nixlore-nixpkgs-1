From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: remove mdDoc from `nixos/modules`
Date: Mon, 01 Apr 2024 21:46:35 +0000
Message-ID: <300745.c2030617965@nixpkgs.nixlore.dev>
In-Reply-To: <300745@nixpkgs.nixlore.dev>
References: <300745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300745#issuecomment-2030617965
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did it a little more sophisticated than `sed`, with `vim` and `:argdo`. I can see that that `mkEnableOption` commit didn't do it right. I'll pursue both a more targeted approach than 1695 files changed and with a more tested script.
