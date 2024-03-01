From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sopwith: init at 2.3.0
Date: Fri, 01 Mar 2024 05:46:41 +0000
Message-ID: <290116.c1972553598@nixpkgs.nixlore.dev>
In-Reply-To: <290116@nixpkgs.nixlore.dev>
References: <290116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290116#issuecomment-1972553598
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for fixing the commit to `maintainers.nix` but it seems like the commit to add the sopwith package is now missing. it is fine for a PR to contain multiple commits. in this case there should be two:

    maintainers: add evilbulgarian
    sopwith: init at 2.3.0
