From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix gsutil
Date: Thu, 21 Nov 2024 23:07:22 +0000
Message-ID: <358015.c2492536275@nixpkgs.nixlore.dev>
In-Reply-To: <358015@nixpkgs.nixlore.dev>
References: <358015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358015#issuecomment-2492536275
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neutral comment (not against or in favour), there is a preference of not including patches in branch (doing fetchPatch instead of embedding the patch directly in nixpkgs)

As such, I would side with pinning the python version to 3.11 while upstream fixes the versions constraints.
