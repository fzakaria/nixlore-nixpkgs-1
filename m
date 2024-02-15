From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffmpy: 0.3.1 -> 0.3.2
Date: Thu, 15 Feb 2024 00:54:52 +0000
Message-ID: <288619.c1945191507@nixpkgs.nixlore.dev>
In-Reply-To: <288619@nixpkgs.nixlore.dev>
References: <288619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288619#issuecomment-1945191507
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't go be in nativeBuildInputs?

`go` is only used in `preCheck`, and is not needed if `doCheck = false`
