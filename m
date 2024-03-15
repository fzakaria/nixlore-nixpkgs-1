From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurobi: pin python3 to python310
Date: Fri, 15 Mar 2024 11:20:19 +0000
Message-ID: <296109.c1999449331@nixpkgs.nixlore.dev>
In-Reply-To: <296109@nixpkgs.nixlore.dev>
References: <296109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296109#issuecomment-1999449331
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version can also be updated to `11.0.1`. Same pinning to python310 is needed for that too.

```
version = "11.0.1"; 
hash = "sha256-oZ7Oz22e4k6cVF3TDFxp/pE+RuU+3p/CatTWj1ci5ZY=";
```
