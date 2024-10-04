From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mercurial via home-manager within nix-darwin is not reading the ~/.config/hg config files
Date: Fri, 04 Oct 2024 10:20:15 +0000
Message-ID: <346194.c2393365045@nixpkgs.nixlore.dev>
In-Reply-To: <346194@nixpkgs.nixlore.dev>
References: <346194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346194#issuecomment-2393365045
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please submit home manager issues to their repo. Thanks. 

Additionally darwin package may not necessarily store it's configs in `.config/hg` but rather in `.hg`.

If anything this should be reported to upstream package repo.
