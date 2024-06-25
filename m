From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got-unwrapped: init at 0.100; got: wrap got-unwrapped with ssh
Date: Tue, 25 Jun 2024 20:09:48 +0000
Message-ID: <322202.c2189881346@nixpkgs.nixlore.dev>
In-Reply-To: <322202@nixpkgs.nixlore.dev>
References: <322202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322202#issuecomment-2189881346
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that `substituteInPlace` provides more flexibility if upstream changes the code around the `execv` calls; a patch is likely to fail just because some surrounding code changes, e.g. added or deleted lines in the source file that do not directly affect the `execv` call…
