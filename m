From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login as Admin to MediaWiki
Date: Fri, 29 Mar 2024 15:57:48 +0000
Message-ID: <290618.c2027418307@nixpkgs.nixlore.dev>
In-Reply-To: <290618@nixpkgs.nixlore.dev>
References: <290618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290618#issuecomment-2027418307
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cheers. Essentially the issue is, Don't use spaces in the MediaWiki name prior to 24.05, Else it will parse incorrectly. The administrator login name should be "admin"
