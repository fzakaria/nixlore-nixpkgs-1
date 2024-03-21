From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: set http.proxy globally for submodules
Date: Thu, 21 Mar 2024 11:12:30 +0000
Message-ID: <295240.c2011970156@nixpkgs.nixlore.dev>
In-Reply-To: <295240@nixpkgs.nixlore.dev>
References: <295240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295240#issuecomment-2011970156
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this when I cloning a repo with submodules behind a proxy. Only the main repo can be cloned and the submodule clone fails with network errors.
