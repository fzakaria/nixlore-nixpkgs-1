From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris cursor bug
Date: Sat, 28 Sep 2024 18:54:20 +0000
Message-ID: <320175.c2380864721@nixpkgs.nixlore.dev>
In-Reply-To: <320175@nixpkgs.nixlore.dev>
References: <320175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320175#issuecomment-2380864721
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as i understand its a problem with lutris runtime specifically. They missing some libraries or not symlinking them correctly for nix. Apparently the problem is with libjansson from their runtime
