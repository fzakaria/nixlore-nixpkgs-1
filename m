From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable tests on darwin
Date: Sat, 23 Nov 2024 16:56:53 +0000
Message-ID: <358248.r2456440947@nixpkgs.nixlore.dev>
In-Reply-To: <358248@nixpkgs.nixlore.dev>
References: <358248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358248#pullrequestreview-2456440947
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw postgresql 13 to 17 build fine for me on this branch with system integrity protection enabled on macos 15.1.1.

I have no way to test macos <15 though.
If this only happens with pg <15, I'd say let's skip the tests for darwin on <15, the issue will resolve itself in two years then ;-)
