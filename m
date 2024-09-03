From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr: avoid fetch-deps in updateScript
Date: Tue, 03 Sep 2024 20:04:10 +0000
Message-ID: <339220.c2327336211@nixpkgs.nixlore.dev>
In-Reply-To: <339220@nixpkgs.nixlore.dev>
References: <339220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339220#issuecomment-2327336211
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fetch-deps building all dependencies and starting an entire development shell with stdenv, phases, hooks and whatnot

Without doing this, it seems like it would be difficult to identify nuget package dependencies that are provided by those dependencies (buildInputs) and wired up with the dotnet hooks.
