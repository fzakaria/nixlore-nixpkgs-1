From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: fix build in flakes
Date: Fri, 20 Oct 2023 23:49:50 +0000
Message-ID: <262410.c1773530330@nixpkgs.nixlore.dev>
In-Reply-To: <262410@nixpkgs.nixlore.dev>
References: <262410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262410#issuecomment-1773530330
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops! I missed that it was an import and not a callPackage there, should be fixed now
