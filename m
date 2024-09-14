From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] [staging] perl: 5.38.2 -> 5.40.0
Date: Sat, 14 Sep 2024 09:15:45 +0000
Message-ID: <333286.c2350925631@nixpkgs.nixlore.dev>
In-Reply-To: <333286@nixpkgs.nixlore.dev>
References: <333286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333286#issuecomment-2350925631
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy my point is that disabling parallelism entirely is even worse for hydra.

Making this tunable is only required for enabling load limits globally. It is not a requirement for applying it in targeted cases like this one.
