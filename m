From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-grep: rename command sg to ast-grep
Date: Sat, 04 Jan 2025 06:42:41 +0000
Message-ID: <369666.r2530176112@nixpkgs.nixlore.dev>
In-Reply-To: <369666@nixpkgs.nixlore.dev>
References: <369666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369666#pullrequestreview-2530176112
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd strongly prefer if we keep the `sg` version around as an optional (it's fine if it's default disabled). This is a breaking change for users, and we should treat it as such, which means adding this to the breaking changes list and not backporting it. 

I also think whether or not the optional is enabled, we'd always want `ast-grep` completions to exist, but only `sg` ones in case said optional is enabled, and keeping the meta main program as `ast-grep` is also fine.
