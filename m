From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Wed, 07 Aug 2024 15:23:01 +0000
Message-ID: <327976.c2273733407@nixpkgs.nixlore.dev>
In-Reply-To: <327976@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#issuecomment-2273733407
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added comment on the removal of the import check for sip4 on python312 and above, due to an upstream bug.

gebner / lovek323 have not been active on nix projects recently, so unless @svanderburg has any feedback on the sip4 changes, I'm hoping this could be ready for merge.
