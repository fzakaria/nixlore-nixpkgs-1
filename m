From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bat: settings keys only accept string values, despite the format accepting bools and numbers as well
Date: Sun, 23 Mar 2025 11:37:25 +0000
Message-ID: <392323.c2746162744@nixpkgs.nixlore.dev>
In-Reply-To: <392323@nixpkgs.nixlore.dev>
References: <392323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392323#issuecomment-2746162744
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably a better idea to implement it as a recursive function, since `str` inside the `map` might not be a string.
