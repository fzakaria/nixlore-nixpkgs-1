From: "Eggflaw" <Eggflaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sun, 07 Apr 2024 08:05:41 +0000
Message-ID: <297426.c2041359683@nixpkgs.nixlore.dev>
In-Reply-To: <297426@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#issuecomment-2041359683
X-GitHub-Login: Eggflaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some debugging, it turns out I don't have to add the line `mkdir build && cd build`. That was also causing the could not load cache cmake error when `dontUseCmakeConfigure` is false
