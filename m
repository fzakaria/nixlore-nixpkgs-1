From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig.hook causes AccessDenied in development shells
Date: Mon, 27 Nov 2023 13:27:38 +0000
Message-ID: <270415.c1827833134@nixpkgs.nixlore.dev>
In-Reply-To: <270415@nixpkgs.nixlore.dev>
References: <270415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270415#issuecomment-1827833134
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just including `zig.hook` in the shell's build inputs has the same result, as does inserting `zig`.
