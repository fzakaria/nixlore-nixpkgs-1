From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Wed, 28 Feb 2024 17:02:05 +0000
Message-ID: <291405.c1969441631@nixpkgs.nixlore.dev>
In-Reply-To: <291405@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#issuecomment-1969441631
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not building from source? From the linked PR it isn't obvious to me.

The author of that PR mentioned that building VLC requires `ibtool` from Xcode, which has no open-source equivalent.
