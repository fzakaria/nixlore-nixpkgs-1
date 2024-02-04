From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gittuf: init at 0.3.0
Date: Sun, 04 Feb 2024 23:02:51 +0000
Message-ID: <285801.c1925957833@nixpkgs.nixlore.dev>
In-Reply-To: <285801@nixpkgs.nixlore.dev>
References: <285801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285801#issuecomment-1925957833
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess we should not install `cli` binary:
> 
> Do you have a better way than removing it in postInstall?

Removing in postInstall is just fine.
