From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lcov-cobertura: fix missing distutils at runtime
Date: Fri, 18 Oct 2024 15:42:21 +0000
Message-ID: <349333.c2422758455@nixpkgs.nixlore.dev>
In-Reply-To: <349333@nixpkgs.nixlore.dev>
References: <349333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349333#issuecomment-2422758455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you didn't import distutils at the time.
