From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.buildEnv: support extending NIX_PYTHONPATH
Date: Thu, 08 Aug 2024 14:51:02 +0000
Message-ID: <261801.c2276024633@nixpkgs.nixlore.dev>
In-Reply-To: <261801@nixpkgs.nixlore.dev>
References: <261801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261801#issuecomment-2276024633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To not break with nested environments. When you use prefixing or suffixing you can mix packages causing breakage.

Check the sitecustomize.py. It also unsets the variables because they should not leak further.
