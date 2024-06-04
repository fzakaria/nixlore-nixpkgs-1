From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.covidsymptom: fix build
Date: Tue, 04 Jun 2024 18:52:56 +0000
Message-ID: <317033.c2148195051@nixpkgs.nixlore.dev>
In-Reply-To: <317033@nixpkgs.nixlore.dev>
References: <317033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317033#issuecomment-2148195051
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also trying to fix it :smile: 

The thing I don't get though: why was the package trying to download data during installation? How come the script was getting called?

Here's what I did, inspired by what you did for immunotation: https://github.com/b-rodrigues/nixpkgs/commit/370d39e23e5142826b47698db0b47cd6666b1b30

which I now realize doesn't make much sense since the data is already included in the package
