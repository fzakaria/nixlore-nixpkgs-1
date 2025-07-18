From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 18 Jul 2025 23:20:26 +0000
Message-ID: <395534.c3091234977@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#issuecomment-3091234977
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah by default it builds with electron 9, but I injected the nixpkgs version into electron builder. And it also seems to work fine. There were a few minor things I had to change to allow it to work, but Ive been using it without issue.

Edit: Yeah I never got the proper flash plugin working, it refuses to load. Which is also why I have it set to use ruffle by default. And it has worked great for me.
