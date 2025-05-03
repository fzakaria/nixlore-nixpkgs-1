From: "mrhota" <mrhota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg cockpit: error enabling admin controls when using cockpit from a different machine within the same network
Date: Sat, 03 May 2025 21:01:02 +0000
Message-ID: <370118.c2848806971@nixpkgs.nixlore.dev>
In-Reply-To: <370118@nixpkgs.nixlore.dev>
References: <370118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370118#issuecomment-2848806971
X-GitHub-Login: mrhota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to get the latest nixpkgs-unstable snapshot. After I upgraded my nixpkgs, everything works. I can log in (after specifying correct `allow-origins`, of course), and I can escalate to Administrative privileges.
