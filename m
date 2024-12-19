From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Thu, 19 Dec 2024 23:58:38 +0000
Message-ID: <362234.c2555978831@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2555978831
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar when you tested wangle against staging-next did you bring over the other libraries too? Fb's codebase is rather intertwined and  pretty much require each library to always be on the same tag.

I'm not too knowledgeable about the branching rules in the nixpkgs repo (other than "something that causes a large amount of rebuilds go into staging else use master", and also the release branches), so I'll defer to your opinion on if this should go into staging-next. I'm happy to do the work if needed though.
