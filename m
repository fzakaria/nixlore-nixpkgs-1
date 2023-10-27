From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: service fails to start, wrong go version is probably used for build
Date: Fri, 27 Oct 2023 14:23:30 +0000
Message-ID: <263580.c1783006282@nixpkgs.nixlore.dev>
In-Reply-To: <263580@nixpkgs.nixlore.dev>
References: <263580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263580#issuecomment-1783006282
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The k3s tests in the PR pass, which means the service starts and a pod runs!
The tests cover enough that I'm fine trusting them for this fix.
I appreciate the offer though!
