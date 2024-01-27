From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rwpspread: init at 0.1.8
Date: Sat, 27 Jan 2024 05:53:39 +0000
Message-ID: <284144.c1913017670@nixpkgs.nixlore.dev>
In-Reply-To: <284144@nixpkgs.nixlore.dev>
References: <284144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284144#issuecomment-1913017670
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverting the change of sourcing the Cargo lock file direct from source as eval here failed.
worked fine locally so would love to see if there's some way to avoid including that big lock-file separately as I do now.
