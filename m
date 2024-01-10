From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jasp-desktop: init at 0.18.2
Date: Wed, 10 Jan 2024 23:52:20 +0000
Message-ID: <266739.c1885939295@nixpkgs.nixlore.dev>
In-Reply-To: <266739@nixpkgs.nixlore.dev>
References: <266739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266739#issuecomment-1885939295
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I moved it to `by-name`.
I had to do some more cleanup now that the package wasn't using `qt6.callPackage`
