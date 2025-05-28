From: "jasonpeacock" <jasonpeacock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Wed, 28 May 2025 17:11:57 +0000
Message-ID: <409848.c2917048887@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2917048887
X-GitHub-Login: jasonpeacock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those following along using `home-manager`, I found that this worked (while waiting on the fix to propagate):

`home-manager switch --option sandbox false`
