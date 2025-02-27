From: "PatrickHuetter" <PatrickHuetter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-ui-canonical: 0.14.6 -> 0.15
Date: Thu, 27 Feb 2025 15:12:25 +0000
Message-ID: <385042.c2688254457@nixpkgs.nixlore.dev>
In-Reply-To: <385042@nixpkgs.nixlore.dev>
References: <385042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385042#issuecomment-2688254457
X-GitHub-Login: PatrickHuetter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue, same for me. WebUI is broken (image logo doesn't load) and if you re-setup via UI, lxc commands get displayed instead of incus commands for token generation.
