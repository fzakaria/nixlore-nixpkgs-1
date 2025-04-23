From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-slack: don't use mkYarnPackage, bump nodejs
Date: Wed, 23 Apr 2025 07:47:35 +0000
Message-ID: <400952.c2823376811@nixpkgs.nixlore.dev>
In-Reply-To: <400952@nixpkgs.nixlore.dev>
References: <400952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400952#issuecomment-2823376811
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are some pointers in https://github.com/matrix-org/matrix-appservice-slack/pull/775/files , but since the app has not been updated for more than 10 months upgrading node might prove difficult. There is also the detail that they ran out of money to maintain the bridges (https://matrix.org/blog/2025/02/crossroads/#doing-less-to-do-better)
