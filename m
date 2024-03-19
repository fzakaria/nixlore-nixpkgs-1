From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdbiDrivers: take upstream patch to prevent Gnucash buffer overflow triggered by glibc 2.38 fortification
Date: Tue, 19 Mar 2024 05:27:47 +0000
Message-ID: <296541.c2005799310@nixpkgs.nixlore.dev>
In-Reply-To: <296541@nixpkgs.nixlore.dev>
References: <296541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296541#issuecomment-2005799310
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnucash builds & works fine, and patch works as intended.

The darwin build failures are unrelated to this change, and gnucash doesn't (currently) build on darwin anyway. Maybe mark as broken if clang?
