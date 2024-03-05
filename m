From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell acting strangely with mesa unstable on wayland
Date: Tue, 05 Mar 2024 21:19:54 +0000
Message-ID: <293581.c1979653743@nixpkgs.nixlore.dev>
In-Reply-To: <293581@nixpkgs.nixlore.dev>
References: <293581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293581#issuecomment-1979653743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend against choosing mesa from a different nixpkgs version than your packages.  Often the mutual dependencies of mesa and the programs (e.g. gnome-shell) clash together.
