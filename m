From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lcov-cobertura: fix missing distutils at runtime
Date: Fri, 18 Oct 2024 15:22:28 +0000
Message-ID: <349333.c2422721668@nixpkgs.nixlore.dev>
In-Reply-To: <349333@nixpkgs.nixlore.dev>
References: <349333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349333#issuecomment-2422721668
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt  for some reason your suggestion caused the file to be unparseable so I did it manually and force pushed. I don't actually need to depend on `distutils` though. Just having `depencencies = [ setuptools ];` seemed to work. I don't know python well enough to know the difference.
