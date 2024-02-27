From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-dotenv: 1.0.0 -> 1.0.1
Date: Tue, 27 Feb 2024 09:46:25 +0000
Message-ID: <291461.c1966162078@nixpkgs.nixlore.dev>
In-Reply-To: <291461@nixpkgs.nixlore.dev>
References: <291461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291461#issuecomment-1966162078
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mihaimaruseac not sure why you requested review from all those people given dotenv only has one maintainer @erikarvstedt 

correct attribute name for python-dotenv is python3Packages.python-dotenv so commit message should be
`python3Packages.python-dotenv: 1.0.0 -> 1.0.1`

`python311Packages.python-dotenv` is also acceptable attribute name as that's current default python version
