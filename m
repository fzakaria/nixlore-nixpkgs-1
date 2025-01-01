From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix build for non x86_64 hostPlatforms
Date: Wed, 01 Jan 2025 11:57:52 +0000
Message-ID: <358590.c2566977482@nixpkgs.nixlore.dev>
In-Reply-To: <358590@nixpkgs.nixlore.dev>
References: <358590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358590#issuecomment-2566977482
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim @emilazy this breaks aarch64-darwin: `error: Invalid property '<boost.stacktrace.from_exception>off': unknown feature 'boost.stacktrace.from_exception'`
