From: "purrpurrn" <purrpurrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-subtitle-lines: init at 0-unstable-2024-05-19
Date: Sun, 01 Sep 2024 20:14:56 +0000
Message-ID: <334694.c2323483611@nixpkgs.nixlore.dev>
In-Reply-To: <334694@nixpkgs.nixlore.dev>
References: <334694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334694#issuecomment-2323483611
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right!

I tested the three (except uosc) packaged OSCs available in nixpkgs. Result: none worked.

I assume I've got to add `buildInputs` into the commit?
