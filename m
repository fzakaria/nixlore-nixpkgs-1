From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mariadb: updates
Date: Fri, 17 Nov 2023 12:05:26 +0000
Message-ID: <267521.c1816274455@nixpkgs.nixlore.dev>
In-Reply-To: <267521@nixpkgs.nixlore.dev>
References: <267521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267521#issuecomment-1816274455
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think some explanation is needed why 10.10 is going but e.g. 10.6 is staying.

Where would you like me to put such an explanation?

I had hoped the diff was self-explanatory, since I'm deleting code that says "Supported until 2023-11-17. TODO: remove ahead of 23.11 branchoff".

Should I rephrase the alias to say something like "because it is end of life upstream"? I just copied the one from `mariadb_104`.
