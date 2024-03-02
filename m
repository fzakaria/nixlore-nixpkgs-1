From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mu: 1.10.8 -> 1.12.0
Date: Sat, 02 Mar 2024 13:31:53 +0000
Message-ID: <291173.c1974798047@nixpkgs.nixlore.dev>
In-Reply-To: <291173@nixpkgs.nixlore.dev>
References: <291173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291173#issuecomment-1974798047
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tips: user should init the mu database again without `mu init --reinit`. Otherwise, mu will throw an `std::excetpion`.
