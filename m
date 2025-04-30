From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Wed, 30 Apr 2025 01:26:39 +0000
Message-ID: <309327.c2840584824@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2840584824
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should squash your later two commits. If you put the unwrapped package in `olympus.passthru.unwrapped`, just have one commit of `olympus: init at xxx`. If you put the unwrapped package in `olympus-unwrapped`, you can either have two commits with `olympus-unwrapped: init at xxx` and `olympus: init at xxx`, or have one commit with `olympus{,-unwrapped}: init at xxx`.
