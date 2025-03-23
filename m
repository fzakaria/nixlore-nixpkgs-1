From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 23 Mar 2025 09:47:50 +0000
Message-ID: <386513.c2746118899@nixpkgs.nixlore.dev>
In-Reply-To: <386513@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#issuecomment-2746118899
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon, I addressed the suggestions and adopted [the definition-list syntax](https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1997665205).

I also add `pytestFlags` attribute description to the list, and merge its `pytestFlags` example into the main example. I moved the `__structuredAttrs` part to a new paragraph below the main example.
