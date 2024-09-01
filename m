From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swaylock-effects
Date: Sun, 01 Sep 2024 19:36:29 +0000
Message-ID: <338879.c2323471745@nixpkgs.nixlore.dev>
In-Reply-To: <338879@nixpkgs.nixlore.dev>
References: <338879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338879#issuecomment-2323471745
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably due to the wayland / wayland-scanner split, https://github.com/NixOS/nixpkgs/pull/338847/files shows how to fix it
