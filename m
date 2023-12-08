From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Fri, 08 Dec 2023 11:47:36 +0000
Message-ID: <271597.c1847043075@nixpkgs.nixlore.dev>
In-Reply-To: <271597@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#issuecomment-1847043075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The naming is already confusing between `buildPythonPackage`/`buildPythonApplication`

💯
I have done a lot with nixpkgs python and it is still hard for me to remember which I am supposed to use.

---

Also if we can get away with not fragmenting things and just shove this under the current system without breaking everything then I would be super happy.
