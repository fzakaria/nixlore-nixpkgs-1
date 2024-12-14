From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] technititum-dns-server: 13.2 -> 13.2.2
Date: Sat, 14 Dec 2024 07:25:39 +0000
Message-ID: <363529.c2542932402@nixpkgs.nixlore.dev>
In-Reply-To: <363529@nixpkgs.nixlore.dev>
References: <363529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363529#issuecomment-2542932402
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Yes](https://github.com/NixOS/nixpkgs/actions/runs/12321724094/job/34393742348?pr=363529#step:5:443), you need to pass in the package at the top so callPackage picks it up but then you might have an infinite recursion.. Which would speak for merging the packages again.. And then create an update script that updates both
