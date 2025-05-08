From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awacs: unbreak, modernize
Date: Thu, 08 May 2025 21:52:40 +0000
Message-ID: <405314.c2864443793@nixpkgs.nixlore.dev>
In-Reply-To: <405314@nixpkgs.nixlore.dev>
References: <405314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405314#issuecomment-2864443793
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest getting rid of the custom `checkPhase` and just using `pytestCheckHook` instead. Seems to WFM.
