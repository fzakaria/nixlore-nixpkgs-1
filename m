From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.11.0 -> 3.11.1
Date: Fri, 20 Dec 2024 08:47:38 +0000
Message-ID: <359535.c2556542175@nixpkgs.nixlore.dev>
In-Reply-To: <359535@nixpkgs.nixlore.dev>
References: <359535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359535#issuecomment-2556542175
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it normal that ovito contains a `ssh_askpass` binary?

Yes, ovito use it to read file from remote over ssh. But I did not test if it works.
