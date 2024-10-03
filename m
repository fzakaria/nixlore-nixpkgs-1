From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxvpn: update bootstrap.json path
Date: Thu, 03 Oct 2024 13:22:38 +0000
Message-ID: <345190.c2391411517@nixpkgs.nixlore.dev>
In-Reply-To: <345190@nixpkgs.nixlore.dev>
References: <345190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345190#issuecomment-2391411517
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not opposed to this change but what is the point?
`install` generally seems to be the preferred tool for copying files in Nixpkgs expressions, should we switch to that while we're at it?
