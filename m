From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/davfs2: fix rfc42 conversion, make settings and extraConfig mutually exclusive, and other cleanup
Date: Wed, 10 Apr 2024 08:19:06 +0000
Message-ID: <302689.c2046875028@nixpkgs.nixlore.dev>
In-Reply-To: <302689@nixpkgs.nixlore.dev>
References: <302689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302689#issuecomment-2046875028
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@firecat53 would you be able to test this? I've verified that (at least with only specifying settings and not extraConfig) the config format follows the manual, and doesn't spit out warnings when building, but I'm not familiar with davfs.
