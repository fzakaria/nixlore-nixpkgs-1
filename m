From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buuf-icon-theme: init at 3.45
Date: Thu, 02 Nov 2023 00:05:04 +0000
Message-ID: <264867.c1789856392@nixpkgs.nixlore.dev>
In-Reply-To: <264867@nixpkgs.nixlore.dev>
References: <264867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264867#issuecomment-1789856392
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a bit of weirdness with the distribution of the package. Dead symlinks, pngs marked with the executable bit, xcf files for only the plus symbol, the `.git` directory included. But that's an upstream issue. Not sure if it's a blocker.
