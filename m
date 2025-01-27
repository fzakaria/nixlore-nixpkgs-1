From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.amazonka: fix build
Date: Mon, 27 Jan 2025 15:41:10 +0000
Message-ID: <376564.c2616103946@nixpkgs.nixlore.dev>
In-Reply-To: <376564@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564#issuecomment-2616103946
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `-test` you'd need to keep, but `-core` can be dropped.
