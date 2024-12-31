From: "greed42" <greed42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentelemetry-collector-contrib unable to start since update to nixos 24.11
Date: Tue, 31 Dec 2024 18:08:57 +0000
Message-ID: <368321.c2566634231@nixpkgs.nixlore.dev>
In-Reply-To: <368321@nixpkgs.nixlore.dev>
References: <368321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368321#issuecomment-2566634231
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stratdev3 I'd leave it open for now; it's still broken in the 24.11 channel after all. It looks like a proper back-port is complex enough that it really deserves its own issue. (I'm not a NixOS maintainer though.)
