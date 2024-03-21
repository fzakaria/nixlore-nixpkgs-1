From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.clustershell: normalize pname
Date: Thu, 21 Mar 2024 17:00:42 +0000
Message-ID: <296000.c2013023444@nixpkgs.nixlore.dev>
In-Reply-To: <296000@nixpkgs.nixlore.dev>
References: <296000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296000#issuecomment-2013023444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> won't changing pname potentially interfere with `nix-env`?

It does but I don't think we have good mechanisms to counter that. So for people that need stable names, they should install packages via  attributes, which is also better for other reasons.
