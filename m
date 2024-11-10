From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .editorconfig: Format .bash files like .sh
Date: Sun, 10 Nov 2024 01:49:03 +0000
Message-ID: <354885.c2466543064@nixpkgs.nixlore.dev>
In-Reply-To: <354885@nixpkgs.nixlore.dev>
References: <354885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354885#issuecomment-2466543064
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good to me, but I'm curious about the rebuild count. If it's primarily dotnet stuff, it can probably go in master. If it's more than that maybe staging.

Good catch! `nixpkgs-review` got to 1,000 packages before coming to a standstill. I've rebased onto staging instead.
