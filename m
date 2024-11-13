From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix cross compilation
Date: Wed, 13 Nov 2024 13:49:28 +0000
Message-ID: <354886.c2473675391@nixpkgs.nixlore.dev>
In-Reply-To: <354886@nixpkgs.nixlore.dev>
References: <354886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354886#issuecomment-2473675391
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also not a blocker for this PR, but we can disable python binding support when not building the python module, just by not introducing python, see https://github.com/storaged-project/libbytesize/blob/dedf521975c2d9aa96ba0c43bcea76bb6e675796/configure.ac#L54
