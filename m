From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Tue, 16 Jan 2024 19:13:30 +0000
Message-ID: <281371.c1894358249@nixpkgs.nixlore.dev>
In-Reply-To: <281371@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#issuecomment-1894358249
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I now wonder what would `buildPackages.wrapCCWith` do in the `useLibsFrom` definition
