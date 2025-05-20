From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: failed to load libGL.so.1: VERR_FILE_NOT_FOUND
Date: Tue, 20 May 2025 09:49:31 +0000
Message-ID: <382233.c2893700855@nixpkgs.nixlore.dev>
In-Reply-To: <382233@nixpkgs.nixlore.dev>
References: <382233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382233#issuecomment-2893700855
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured the problem with `glxgears` was actually due to a sway config file problem. The default sway config file (as provided by `programs.sway`) works fine.
