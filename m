From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Fri, 02 Feb 2024 21:30:18 +0000
Message-ID: <285888.c1924727704@nixpkgs.nixlore.dev>
In-Reply-To: <285888@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1924727704
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am understanding your PR correctly, it is designed to fix cases where the two versions are defined by the same file, called with different arguments? That is not the case here, the two versions have very different setups and so use different files.
