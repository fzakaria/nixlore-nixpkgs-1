From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: Fix checkPhase error
Date: Tue, 07 Nov 2023 12:18:14 +0000
Message-ID: <266047.c1798391509@nixpkgs.nixlore.dev>
In-Reply-To: <266047@nixpkgs.nixlore.dev>
References: <266047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266047#issuecomment-1798391509
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ nixpkgs-review rev HEAD
![image](https://github.com/NixOS/nixpkgs/assets/22085373/6dedb9ad-d919-4965-97bb-34cff8aa4ca0)
`python3.10-icontract` fails, but it was broken before too, as it depended on deal (which was broken) so I didn't introduce any new breakages
