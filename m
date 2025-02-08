From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sat, 08 Feb 2025 09:40:06 +0000
Message-ID: <380299.r2603403935@nixpkgs.nixlore.dev>
In-Reply-To: <380299@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#pullrequestreview-2603403935
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * This was working already due to a transitive dependency on `python3`, but it was for the _build_ platform, which means cross compilation failed.

Should we set `strictDeps` to make sure this doesn't happen in future?
