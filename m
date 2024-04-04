From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeNeovimConfig: add support for passthru lua plugin dependencies
Date: Thu, 04 Apr 2024 15:32:45 +0000
Message-ID: <301573.c2037533152@nixpkgs.nixlore.dev>
In-Reply-To: <301573@nixpkgs.nixlore.dev>
References: <301573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301573#issuecomment-2037533152
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I'm about to test this against a vim package that isn't part of nixpkgs yet.~ Alright, that works how I hoped it would. I was able to move some `extraLuaPackages` into `passthru.luaDependencies` for the particular plugin for which they were needed.
