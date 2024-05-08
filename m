From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .steamtinkerlaunch-wrapped syntax errors
Date: Wed, 08 May 2024 19:50:02 +0000
Message-ID: <309510.c2101314361@nixpkgs.nixlore.dev>
In-Reply-To: <309510@nixpkgs.nixlore.dev>
References: <309510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309510#issuecomment-2101314361
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't really use steamtinkerlaunch on NixOS this way, you will need a FHS compliant environment for it so eg. bottles or Steam. If you want to use it for a game on Steam then edit its launch options and put `steamtinkerlaunch %command%`
