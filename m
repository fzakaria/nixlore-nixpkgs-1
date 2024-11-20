From: "AnthonyUtt" <AnthonyUtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Wed, 20 Nov 2024 20:44:57 +0000
Message-ID: <349053.c2489509640@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2489509640
X-GitHub-Login: AnthonyUtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently seeing this issue on both `unstable` and `unstable-small` channels, seems to be coming from `haskellPackages.ShellCheck`, which is littered all over my system flake. I haven't been able to update for a few weeks now, going to try out overriding `unordered-containers` in an overlay and see if that fixes it for now. Will update back here later.
