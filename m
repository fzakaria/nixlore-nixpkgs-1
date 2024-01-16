From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 16 Jan 2024 22:02:37 +0000
Message-ID: <279927.c1894591623@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1894591623
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was banging my head against a wall trying to get it work without cudatoolkit, then realized your pr suggestions @SomeoneSerge in #273665 did it so I've just implemented those here. Running the `nixpkgs-review` again locally and will post results when done but worked on my test repo for the meanwhile.
