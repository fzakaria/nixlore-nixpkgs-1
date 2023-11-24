From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Fri, 24 Nov 2023 09:22:00 +0000
Message-ID: <269356.c1825369840@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1825369840
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. One thing I still don't understand (but probably simply because I don't understand release job sets yet) is, why this would be necessary on package sets which don't have `recurseIntoAttrs`? Why would it recurse into them at all in the first place?

Also if your hope is that Nixpkgs one day fully evaluates without errors, I fear that this might never happen. A more realistic approach would be to have a `catch` function truly worthy of its name. (Or a more lazy package system so that we don't have to drag tons of stuff through `mkDerivation`)
