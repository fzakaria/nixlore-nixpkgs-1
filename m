From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie should be independent of cinnamon
Date: Sun, 21 Jan 2024 15:57:50 +0000
Message-ID: <282584.c1902678678@nixpkgs.nixlore.dev>
In-Reply-To: <282584@nixpkgs.nixlore.dev>
References: <282584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282584#issuecomment-1902678678
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of them want to set a theming options for lightdm, thus failing the build, and requiering the user to explicitly select which theme they want to use by setting the option them self.
