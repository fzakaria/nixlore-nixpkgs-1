From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin: refactor (enable thumbnails on non plasma desktops)
Date: Sun, 22 Sep 2024 09:55:03 +0000
Message-ID: <343689.c2366467240@nixpkgs.nixlore.dev>
In-Reply-To: <343689@nixpkgs.nixlore.dev>
References: <343689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343689#issuecomment-2366467240
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is intentional. Optional features are, well, optional, and we don't want to have all of this in the closure for every install. Also, this is the Qt5 version of Dolphin.
