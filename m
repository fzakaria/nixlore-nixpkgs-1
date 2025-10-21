From: "MartinLoeper" <MartinLoeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching npm deps from multiple lock files
Date: Tue, 21 Oct 2025 08:19:34 +0000
Message-ID: <413487.c3425364677@nixpkgs.nixlore.dev>
In-Reply-To: <413487@nixpkgs.nixlore.dev>
References: <413487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413487#issuecomment-3425364677
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to take into account npm-shrinkwrap.json instead of package-lock.json. That is something I tried to do because the following project e.g. only has the former one: https://github.com/pnp/cli-microsoft365
