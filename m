From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmw: disable asan and ubsan from subproject, add `gettext` for Darwin
Date: Wed, 07 May 2025 21:55:15 +0000
Message-ID: <404929.c2860481549@nixpkgs.nixlore.dev>
In-Reply-To: <404929@nixpkgs.nixlore.dev>
References: <404929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404929#issuecomment-2860481549
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. Production software should generally not be built with asan and ubsan - it is a debugging feature and generally unsafe to use for final builds.
