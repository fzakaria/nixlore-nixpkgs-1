From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bat: settings keys only accept string values, despite the format accepting bools and numbers as well
Date: Sun, 23 Mar 2025 11:20:15 +0000
Message-ID: <392323.c2746154624@nixpkgs.nixlore.dev>
In-Reply-To: <392323@nixpkgs.nixlore.dev>
References: <392323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392323#issuecomment-2746154624
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, we *could* do some quick refactor and make the generator accept non-string values.


Or we can just set `type = attrsOf str;` and call it a day.
