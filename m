From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: Install shell completions
Date: Fri, 03 May 2024 20:00:51 +0000
Message-ID: <308055.c2093681484@nixpkgs.nixlore.dev>
In-Reply-To: <308055@nixpkgs.nixlore.dev>
References: <308055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308055#issuecomment-2093681484
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta` should be the last attribute
moved `postInstall` above `meta` and squashed
