From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alexandria: init at 0.12
Date: Fri, 04 Oct 2024 04:30:40 +0000
Message-ID: <345926.c2392793880@nixpkgs.nixlore.dev>
In-Reply-To: <345926@nixpkgs.nixlore.dev>
References: <345926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345926#issuecomment-2392793880
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/b01558c66d919c841533b6bd66350a8fd86e7a8c was working well, what was the ofborg error? If it was related to darwin platform, it was because we forgot meta.platforms.
