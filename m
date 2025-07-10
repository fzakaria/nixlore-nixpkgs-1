From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cibuildwheel: init at 4.2.0
Date: Thu, 10 Jul 2025 11:33:32 +0000
Message-ID: <423815.c3057070361@nixpkgs.nixlore.dev>
In-Reply-To: <423815@nixpkgs.nixlore.dev>
References: <423815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423815#issuecomment-3057070361
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built wheels for a small sample project on x86_64 and aarch64, seems to work just fine (why wouldn't it, I guess)

while this package could do with some small automated tests (possibly even running cibuildwheel's own integration tests), I don't really feel like digging into that right now - for now, I think this is ready to go!
