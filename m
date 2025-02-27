From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: refactor
Date: Thu, 27 Feb 2025 17:11:53 +0000
Message-ID: <383882.c2688597153@nixpkgs.nixlore.dev>
In-Reply-To: <383882@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882#issuecomment-2688597153
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darn missing trailing comma 😂 should be fixed now.
EDIT: It's not; `meta.mainProgram` is expected to be set, but the repository is a toolkit, so it contains 7 different programs. Do I just set any one of them, or can you point me to a package that specifies multiple programs? @GaetanLepage
