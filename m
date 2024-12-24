From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.numpy
Date: Tue, 24 Dec 2024 15:29:15 +0000
Message-ID: <366441.c2561233559@nixpkgs.nixlore.dev>
In-Reply-To: <366441@nixpkgs.nixlore.dev>
References: <366441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366441#issuecomment-2561233559
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fine on regular `x86_64-linux` platforms; I will go ahead and close this since it seems like we can do much about Rosetta2 being potentially broken here.

For everyone else coming here, I just went ahead and disabled the failing tests whilst on rosetta.
