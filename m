From: "ndean-bdaii" <ndean-bdaii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Fri, 22 Nov 2024 12:50:27 +0000
Message-ID: <356274.c2493689814@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2493689814
X-GitHub-Login: ndean-bdaii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up solving the problem on my side by getting rid of the neorg overlay since it is no longer needed (Nixvim supports neorg again out of the box).
