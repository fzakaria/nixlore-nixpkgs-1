From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lesspipe: cross-compilation regressed
Date: Wed, 27 Mar 2024 03:49:43 +0000
Message-ID: <295072.c2021872515@nixpkgs.nixlore.dev>
In-Reply-To: <295072@nixpkgs.nixlore.dev>
References: <295072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295072#issuecomment-2021872515
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that lesspipe cross compiling is working with https://github.com/NixOS/nixpkgs/pull/298515 and https://github.com/NixOS/nixpkgs/pull/298001. `xdg-utils` is still having issues though. Will ping abathur in the corresponding issue.
