From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 16:56:46 +0000
Message-ID: <391574.c3707198656@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-3707198656
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for backporting itself, the packages SHOULD be backported. The module update is an enormous breaking change although i'd be happy if it also gets backported.

Regarding graphical sessions, if one wants to launch a graphical application, it must be run under `kmscon-launch-gui`, might have to be put in docs?
