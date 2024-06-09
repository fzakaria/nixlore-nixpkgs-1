From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.{RNifti,RNiftyReg}: fix build
Date: Sun, 09 Jun 2024 05:32:28 +0000
Message-ID: <318296.c2156328937@nixpkgs.nixlore.dev>
In-Reply-To: <318296@nixpkgs.nixlore.dev>
References: <318296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318296#issuecomment-2156328937
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi

as @jbedo mentioned, this has been addressed here https://github.com/NixOS/nixpkgs/pull/316359 and here https://github.com/NixOS/nixpkgs/pull/315350

we are in the process of updating the R packages set

https://github.com/NixOS/nixpkgs/pull/315015

so when this happens we open PRs against 'r-updates' which then get first merged there and then this gets merged against master

I made this website here https://raw.githack.com/b-rodrigues/nixpkgs-r-updates-fails/targets-runs/output/r-updates-fails.html

which helps keep track of what was fixed and what needs reviewing etc.
