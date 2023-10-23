From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: revert defaults to openpgp in 2.4 branch
Date: Mon, 23 Oct 2023 13:56:32 +0000
Message-ID: <262928.c1775264132@nixpkgs.nixlore.dev>
In-Reply-To: <262928@nixpkgs.nixlore.dev>
References: <262928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262928#issuecomment-1775264132
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised that this causes so many rebuilds. Do so many packages use the 2.4 branch of GnuPG, or is this perhaps a misdetection because of the generic nature of the gnupg22/24 package structure?
