From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: partially revert #181674
Date: Mon, 23 Oct 2023 20:04:35 +0000
Message-ID: <262135.c1775935447@nixpkgs.nixlore.dev>
In-Reply-To: <262135@nixpkgs.nixlore.dev>
References: <262135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262135#issuecomment-1775935447
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp You would only be affected by this if you tested nvidia 545 beta release (it was merged couple days ago) and didn't use X11 Server (as root).
This is basically a workaround around the bug in the upstream beta.
