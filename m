From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 3.13.6 -> 3.13.25
Date: Thu, 30 Jan 2025 21:43:03 +0000
Message-ID: <372487.c2625658567@nixpkgs.nixlore.dev>
In-Reply-To: <372487@nixpkgs.nixlore.dev>
References: <372487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372487#issuecomment-2625658567
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pr closed, but this is the current status on upstream:

> urllib3 >=2 has changes that require vcr cassettes to be upgraded. Requirements of some of our deps (boto?) require urllib3 <2 on python < 3.10. In order to not be running different versions of urllib on different versions of python, this is pinned in our deps. This can be removed completely if the issue gets solved. https://github.com/kevin1024/vcrpy/issues/719

The issue seems limited in scope, does not break the tests, and already existed on the currently packaged version.
