From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape: SIGPIPE / coredump when copying a shape
Date: Mon, 10 Mar 2025 12:03:38 +0000
Message-ID: <384803.c2710356174@nixpkgs.nixlore.dev>
In-Reply-To: <384803@nixpkgs.nixlore.dev>
References: <384803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384803#issuecomment-2710356174
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @HimbeersaftLP, that issue speaks of removing the `icc` settings in `.local/share/icc`, but I do not have this folder present (creating the folder does not fix the issue).

Removing or resetting the Inkscape settings also does not work.

My error also seems to differ from the one in the issue, I do not have the ` CMSSystem::load_profiles: /usr/share/color/icc/colord/x11-colors.icc is not an ICC file!` in my logs.

Should I make an issue in the inkscape isue tracker?
