From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: init
Date: Tue, 31 Dec 2024 21:54:00 +0000
Message-ID: <368690.c2566726503@nixpkgs.nixlore.dev>
In-Reply-To: <368690@nixpkgs.nixlore.dev>
References: <368690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368690#issuecomment-2566726503
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some experiments to run the CI in the github fork instead of the NixOS org.
Problem is reporting though: https://github.com/Mic92/nixpkgs/blob/main/.github/workflows/build.yml

Otherwise I would also agree that we shouldn't run this in the nixpkgs org since those rebuilds could easily block evaluation runs.
