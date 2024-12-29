From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dekko: init at 0.4.1
Date: Sun, 29 Dec 2024 22:59:04 +0000
Message-ID: <369062.c2564859784@nixpkgs.nixlore.dev>
In-Reply-To: <369062@nixpkgs.nixlore.dev>
References: <369062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369062#issuecomment-2564859784
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay it builds and runs now :partying_face: 

As you said it fails to connect to mail accounts. But in the log I see it wants to connect to a "qcop server" which is probably run by background daemon dekkod. The binary for dekkod seems to be missing :eyes:
