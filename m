From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Mon, 12 May 2025 19:24:08 +0000
Message-ID: <406307.c2873743656@nixpkgs.nixlore.dev>
In-Reply-To: <406307@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#issuecomment-2873743656
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read the error in the later run, it tells you to set `sandbox` configuration option to `relaxed` — that’s what you have to do to get this to work.
