From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: 2.3.6 -> 3.0.0
Date: Tue, 30 Jul 2024 12:39:44 +0000
Message-ID: <328055.c2258253808@nixpkgs.nixlore.dev>
In-Reply-To: <328055@nixpkgs.nixlore.dev>
References: <328055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328055#issuecomment-2258253808
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be reasonable to have both versions in nixpkgs? We could set version 3 as the default while keeping version 2 available for programs like fava that still depend on the older version. There are already pull requests to package the components that have been moved to subprojects (#325917, #325901), which rely on this update.
