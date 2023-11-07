From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: Fix checkPhase error
Date: Tue, 07 Nov 2023 12:44:53 +0000
Message-ID: <266047.c1798430067@nixpkgs.nixlore.dev>
In-Reply-To: <266047@nixpkgs.nixlore.dev>
References: <266047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266047#issuecomment-1798430067
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador  Hmm I see, but this edge case shouldn't be possible, because if a project uses deal as a dependency then it has to use typeguard3 anyway.
