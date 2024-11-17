From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl-with-scripts: init as override of libpsl
Date: Sun, 17 Nov 2024 19:53:59 +0000
Message-ID: <350833.c2481500661@nixpkgs.nixlore.dev>
In-Reply-To: <350833@nixpkgs.nixlore.dev>
References: <350833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350833#issuecomment-2481500661
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could have `libpsl-scripts` depend on `libpsl`? That would be my ideal solution, we so don't get two copies of the library in closures, potentially causing problems.
