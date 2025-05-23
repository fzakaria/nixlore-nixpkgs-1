From: "dyamon" <dyamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Fri, 23 May 2025 06:37:18 +0000
Message-ID: <409848.c2903418812@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2903418812
X-GitHub-Login: dyamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh thanks.
Actually now that I look at the PR, I tried exporting `NIX_SSL_CERT_FILE` pointing at the system `ca-bundle.crt`, but it either did not solve it or it did not pick up the variable.

idk, is this relevant in any way?
