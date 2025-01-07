From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beam_minimal.packages.erlang_27 requires building erlang_26
Date: Tue, 07 Jan 2025 16:22:19 +0000
Message-ID: <322168.c2575716907@nixpkgs.nixlore.dev>
In-Reply-To: <322168@nixpkgs.nixlore.dev>
References: <322168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322168#issuecomment-2575716907
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we still need to build two erlangs to get to the full release, we are no longer requiring a different version. So 27 depends on 27 without docs. https://github.com/NixOS/nixpkgs/blob/0efc013f28aed0b5e5b151957c97936b5d72c5ae/pkgs/top-level/beam-packages.nix#L38
