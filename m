From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Sun, 10 Nov 2024 06:18:12 +0000
Message-ID: <350645.r2425654877@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#pullrequestreview-2425654877
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i personally still don't like the idea of switching package managers and maintaining an entirely different lockfile in-tree. this unnecessarily increases maintenance burden and i doubt r-ryantm knows how to update this automatically. please correct me if i am wrong.

otherwise, looks okay. remember to add a release note.
