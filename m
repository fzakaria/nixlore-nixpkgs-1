From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: Frameworks 6.2.x -> 6.3
Date: Sun, 23 Jun 2024 18:19:29 +0000
Message-ID: <318031.c2185260528@nixpkgs.nixlore.dev>
In-Reply-To: <318031@nixpkgs.nixlore.dev>
References: <318031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318031#issuecomment-2185260528
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Do you know how to use extra-cmake-modules from kf6? Compilation of the next release of kdiff3 which depends on extra-cmake-modules >= 6.x is broken with its current nixpkgs build configuration, since 001d9ebde083e6237af8a1ee6157c9ba9341d9a3
