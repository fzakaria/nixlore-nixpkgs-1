From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] haskellPackages: update hackage
Date: Sat, 07 Sep 2024 16:02:34 +0000
Message-ID: <339272.c2335699492@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272#issuecomment-2335699492
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I noticed with one of the new packages `tiktoken` is that it requires `base64_1_0` instead of `base64`. Not sure how to contribute but I thought I would give a heads up while I'm testing using it before this pr gets merged.
