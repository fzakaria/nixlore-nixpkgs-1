From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: mark darwin platforms as badPlatforms
Date: Thu, 27 Mar 2025 13:22:38 +0000
Message-ID: <392215.c2758027876@nixpkgs.nixlore.dev>
In-Reply-To: <392215@nixpkgs.nixlore.dev>
References: <392215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392215#issuecomment-2758027876
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into the `std::char_traits<int>` not defined issue and made a PoC at the upstream discussion: https://github.com/mapnik/mapnik/issues/4499#issuecomment-2757961278

But curious how it manages to work on homebrew.
