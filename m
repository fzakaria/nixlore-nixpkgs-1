From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 15:00:20 +0000
Message-ID: <385356.c2708901108@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#issuecomment-2708901108
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm.... @SuperSandro2000 how did you check the changes you force pushed last?

Because the change to `pyproject = true` and pulling the `setuptools` dependency out to the `build-system` does not work for me on darwin. I would like to know how it can work for you?
