From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.12 -> 1.9.13
Date: Sun, 11 Feb 2024 17:32:23 +0000
Message-ID: <287512.c1937817346@nixpkgs.nixlore.dev>
In-Reply-To: <287512@nixpkgs.nixlore.dev>
References: <287512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287512#issuecomment-1937817346
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yeah, the option should've been labelled as internal actually, so that it doesn't show up in the option search.

@qbit you're using this because you're running tests against fwupd? I'd suggest that you use the newly added option in the fwupd config to enable all the testing stuff then, does that work for you?
