From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: 2.33.0 -> 2.37.1
Date: Sun, 11 May 2025 20:07:38 +0000
Message-ID: <402860.r2831493333@nixpkgs.nixlore.dev>
In-Reply-To: <402860@nixpkgs.nixlore.dev>
References: <402860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402860#pullrequestreview-2831493333
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add `patchelf` to darwin's `nativeBuildInputs` and the list of inputs at the top.
