From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Fri, 05 Sep 2025 16:56:52 +0000
Message-ID: <371556.c3259129375@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3259129375
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a quick poke around the binary it seems the webkit 4.0 is hard required by the binary. I don't really have any idea to mitigate this problem without enable insecure. 

The latest version is still 1.1.3 and we probably have to wait on UniFi to fix this vulnerable deps.
