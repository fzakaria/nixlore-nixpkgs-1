From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lesspipe: cross-compilation regressed
Date: Mon, 25 Mar 2024 21:50:35 +0000
Message-ID: <295072.c2018980240@nixpkgs.nixlore.dev>
In-Reply-To: <295072@nixpkgs.nixlore.dev>
References: <295072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295072#issuecomment-2018980240
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar regression + fix in xdg-utils: https://github.com/NixOS/nixpkgs/pull/299023

I would suggest not to add resholve in important packages until this problem is resolved.
