From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sat, 18 Jan 2025 17:19:47 +0000
Message-ID: <374461.c2599795839@nixpkgs.nixlore.dev>
In-Reply-To: <374461@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#issuecomment-2599795839
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out optional-dependencies from main dependencies. (Injecting them into test run because some tests require them.)
