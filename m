From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mamba-cpp: init at 2.0.5
Date: Tue, 18 Feb 2025 15:10:06 +0000
Message-ID: <352030.c2665995314@nixpkgs.nixlore.dev>
In-Reply-To: <352030@nixpkgs.nixlore.dev>
References: <352030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352030#issuecomment-2665995314
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems really weird to me that in a `nix shell` you don't need to define `MAMBA_ROOT_PREFIX`.
In principle just to get the help screen you shouldn't need to define `MAMBA_ROOT_PREFIX`.
Does anyone have any ideas why this happens?
