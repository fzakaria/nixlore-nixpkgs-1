From: "computerdane" <computerdane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Wed, 23 Apr 2025 00:04:07 +0000
Message-ID: <399767.c2822745826@nixpkgs.nixlore.dev>
In-Reply-To: <399767@nixpkgs.nixlore.dev>
References: <399767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399767#issuecomment-2822745826
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try removing any extra substituters you have too. I remember that when my build was failing, it was getting something from `cache.ngi0.nixos.org`, so I removed it as a substituter
