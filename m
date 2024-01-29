From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Mon, 29 Jan 2024 15:20:13 +0000
Message-ID: <283878.c1914916849@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-1914916849
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for feedback!

> Builded, however i cannot use this cli.

Any errors? It needs to be passed the path to a browser executable with a flag -- my initial submission used a wrapper to provide one by default, but then would give errors if a user used a different one (due the duplicated argument), so I left it off to allow users to provide their own as needed.

> Can you provide sample command to execute and test it works?

Yes -- in the package itself, as a comment? Or here?

> Could you add some tests to this package itself as well?

Happy to, though this is a web scraper, so I assume the sandbox would make any tests fail.
