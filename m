From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Thu, 25 Jan 2024 20:57:18 +0000
Message-ID: <275701.c1910983980@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1910983980
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's something I haven't been able to solve either. When I branch from the tip of master, it has to build a massive number of packages, and it fails in obscure corners of the transitive closure. I'll try it again. 🤞🏻
