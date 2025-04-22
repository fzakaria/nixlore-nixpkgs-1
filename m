From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Tue, 22 Apr 2025 19:13:35 +0000
Message-ID: <318226.c2822248132@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2822248132
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a reason this had to define a custom nix envvar, instead of just using the generic `CMAKE_SYSTEM_*` variables that already exist?

yes, because they don't work. IIRC the ignore_xxx_path will also ignore things in `PATH` which is not what we want.
