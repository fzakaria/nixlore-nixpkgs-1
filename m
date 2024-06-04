From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig-0.12.0
Date: Tue, 04 Jun 2024 21:27:59 +0000
Message-ID: <317055.c2148445334@nixpkgs.nixlore.dev>
In-Reply-To: <317055@nixpkgs.nixlore.dev>
References: <317055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2148445334
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like this PR https://github.com/NixOS/nixpkgs/pull/314987 may have added `strictDeps` and the CI was failing for darwin. (i didn't look too closely)
