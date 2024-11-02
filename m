From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnixxml: fix darwin build
Date: Sat, 02 Nov 2024 18:29:34 +0000
Message-ID: <353179.c2453086412@nixpkgs.nixlore.dev>
In-Reply-To: <353179@nixpkgs.nixlore.dev>
References: <353179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353179#issuecomment-2453086412
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about setting a std= instead to cover other options as well? In case the compilers get updated again, we won't have to go back for another update.
