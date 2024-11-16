From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Sat, 16 Nov 2024 18:23:12 +0000
Message-ID: <354999.r2440783942@nixpkgs.nixlore.dev>
In-Reply-To: <354999@nixpkgs.nixlore.dev>
References: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999#pullrequestreview-2440783942
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And do make the changes atomically in seperate commits.

Like:

1. Support finalAttrs pattern
2. Improve overridebility
