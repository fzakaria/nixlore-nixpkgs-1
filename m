From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk21, openjfx21: update
Date: Mon, 27 May 2024 14:15:23 +0000
Message-ID: <313928.r2081034522@nixpkgs.nixlore.dev>
In-Reply-To: <313928@nixpkgs.nixlore.dev>
References: <313928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313928#pullrequestreview-2081034522
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Perhaps this should indeed target staging...

I've tested building and running `ammonite` (which is a binary), and building and running `s3proxy` (which is built with maven), both seemed fine.

Testing everything doesn't seem appropriate, but perhaps we should come up with a 'standard' set of tests we want to run when updating the default jdk?

Reviewed-by: raboof <raboof@users.noreply.github.com>
