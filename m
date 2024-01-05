From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-design-demo: init at unstable-2024-01-08
Date: Fri, 05 Jan 2024 00:40:07 +0000
Message-ID: <266376.c1877957431@nixpkgs.nixlore.dev>
In-Reply-To: <266376@nixpkgs.nixlore.dev>
References: <266376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266376#issuecomment-1877957431
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it, but unfortunately that's not sufficient. `import` is different from `!include` in terms of working directory -- the former uses the directory that contains the included file, and the later uses that of the including file.
