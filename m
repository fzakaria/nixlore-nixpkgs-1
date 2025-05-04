From: "f4z3r" <f4z3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.sofa: init at 2024-04-30
Date: Sun, 04 May 2025 20:00:09 +0000
Message-ID: <308073.c2849391004@nixpkgs.nixlore.dev>
In-Reply-To: <308073@nixpkgs.nixlore.dev>
References: <308073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308073#issuecomment-2849391004
X-GitHub-Login: f4z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes if you don't setup some command templates in the config, it will not do anything as there is nothing to choose from. I could update sofa that it creates some dummy config with a sample template if launched without a config. Not sure how useful that would be though.
