From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad_1_7: init at 1.7.1
Date: Fri, 08 Dec 2023 21:48:04 +0000
Message-ID: <272973.c1847884044@nixpkgs.nixlore.dev>
In-Reply-To: <272973@nixpkgs.nixlore.dev>
References: <272973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272973#issuecomment-1847884044
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to set `nomad = nomad_1_7;` further up in the file, or does that break something? I can't seem to find any dependents, but there's a nixos test we could run
