From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cmakeMinimal
Date: Sun, 14 Apr 2024 15:08:26 +0000
Message-ID: <304011.c2054092172@nixpkgs.nixlore.dev>
In-Reply-To: <304011@nixpkgs.nixlore.dev>
References: <304011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304011#issuecomment-2054092172
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`g++: fatal error: Killed signal terminated program cc1plus` This is most likely due to your system running out of memory.
