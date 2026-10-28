From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] qgroundcontrol: 4.4.5 -> 5.1.5
Date: Wed, 28 Oct 2026 18:05:20 +0000
Message-ID: <412266.c6476762090@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266#issuecomment-6476762090
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... whoops, I forgot to do it. ulog-cpp should definitely be its own derivation, I sent a PR upstream (which was merged) to even give it its own cmake packaging so it can operate as a fully independent library: https://github.com/PX4/ulog_cpp/pull/15. The others are more complicated but TBH this is absolutely something that AI could do relatively easily. Guess I'll try to get this done tonight.
