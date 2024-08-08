From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foot: 1.17.2 -> 1.18.1
Date: Thu, 08 Aug 2024 22:51:16 +0000
Message-ID: <331804.r2228990883@nixpkgs.nixlore.dev>
In-Reply-To: <331804@nixpkgs.nixlore.dev>
References: <331804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331804#pullrequestreview-2228990883
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add `-Dwerror=false` to `mesonFlags` which should alleviate the ofborg failure (probably best done in a separate commit). The clang unused args warning is a bit of a nuisance with the werror by default packages…
