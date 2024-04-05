From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: init at v0.0.61
Date: Fri, 05 Apr 2024 14:03:17 +0000
Message-ID: <299859.c2039892638@nixpkgs.nixlore.dev>
In-Reply-To: <299859@nixpkgs.nixlore.dev>
References: <299859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299859#issuecomment-2039892638
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the link mentions doing
 ```
  postFetch = ''
    rm -rf $out/.git
  '';
  ```
  that seems like the most straightforward ?
