From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Wed, 09 Apr 2025 22:13:06 +0000
Message-ID: <383648.c2791099951@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2791099951
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, to add to my report, I am getting this for extensions that need updates. Not sure if it's an upsteam issue, issue with OpenVSX, or something to do with the packaging here in this PR:

> Cannot install 'vscode-nushell-lang' extension because OpenVSCode Server cannot verify the extension signature
Signature verification was not executed.
