From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Wed, 03 Jan 2024 11:10:52 +0000
Message-ID: <277642.c1875199614@nixpkgs.nixlore.dev>
In-Reply-To: <277642@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#issuecomment-1875199614
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@duament could you test this PR again? I've changed the flag from `-t` to `-tt` which should hopefully fix it
