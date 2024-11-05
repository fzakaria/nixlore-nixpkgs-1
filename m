From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 05 Nov 2024 09:37:53 +0000
Message-ID: <306767.c2456684734@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2456684734
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pluiedev I think your definition is more about the clean room concept but misses the reverse-engineering part.

My understanding of the concept is that it's a way to do legally-safe reverse-engineering, so from the assembly, not the source code. The goal is to write compatible software to existing proprietary one.

2 teams are formed, and mustn't talk to each other to avoid contamination.
Team A does the reverse engineering of the machine code and writes a specification.

The specification is given to Team B who will write the "clean room" implementation.

And a legal team must also supervise the whole process to ensure conformity.

As in your example, nouveau was developed without access to nvidia source code but they still had to do this whole process to avoid any infringement risks.

Another famous example is when Compaq and Phoenix used clean room reverse engineering to create an IBM compatible bios in the 80s. This is how the whole "IBM-compatible PC" concept started.
