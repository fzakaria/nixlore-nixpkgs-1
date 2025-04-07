From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Mon, 07 Apr 2025 21:35:15 +0000
Message-ID: <384531.c2784682770@nixpkgs.nixlore.dev>
In-Reply-To: <384531@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#issuecomment-2784682770
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, sdl image falls back to using STB image for png and jpeg, when the lib are not provided, which is a security nightmare. So I suggest providing those and explicitly disabling stb -DSDLIMAGE_BACKEND_STB=OFF .

gonna look into that tmrw.
