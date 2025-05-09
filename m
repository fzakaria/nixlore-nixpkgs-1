From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-heart: 0.40.19 -> 0.40.20
Date: Fri, 09 May 2025 20:22:36 +0000
Message-ID: <404964.c2867799156@nixpkgs.nixlore.dev>
In-Reply-To: <404964@nixpkgs.nixlore.dev>
References: <404964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404964#issuecomment-2867799156
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can figure out the expected version of `anytype-heart` in `https://github.com/anyproto/anytype-ts/blob/v<tag>/middleware.version`, so for 0.46.5, the new bug fix release, it is [0.40.21](https://github.com/anyproto/anytype-ts/blob/v0.46.5/middleware.version). From now on, we will use this version only. This should remove this kind of issues for future releases.
