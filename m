From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Mon, 03 Jun 2024 15:34:38 +0000
Message-ID: <316934.r2094219808@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#pullrequestreview-2094219808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should document in the options that null means upstreams defaults. Also we should add a release note entry. 

Did you do a comparison which algorithms are now enabled again? Is there maybe some upstream guidance we could use instead like those algorithms are soon to be disabled by default and if you can, you should already disable them?
