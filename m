From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Tue, 30 Jul 2024 16:37:21 +0000
Message-ID: <324252.c2258766979@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2258766979
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/330894#issue-2435864886 - you might want to try the new `550.107.02` driver since the changelog mentions a bunch of stability fixes. In general you might want to considering going back to the `production` driver if the stable/beta drivers are causing issues.
