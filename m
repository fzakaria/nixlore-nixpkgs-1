From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.gitdb: 4.0.10 -> 4.0.11
Date: Tue, 21 Nov 2023 16:35:57 +0000
Message-ID: <268913.c1821270607@nixpkgs.nixlore.dev>
In-Reply-To: <268913@nixpkgs.nixlore.dev>
References: <268913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268913#issuecomment-1821270607
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Essentially, those changes are incorrect: SkyTemple 1.5.5 is incompatible with skytemple-files and skytemple-dtef at version 1.6 (the application won't even boot when using 1.6, and even if it did, it probably wouldn't go well). 

fwiw this will be fixed with SkyTemple 1.6 and stricter dependency requirements.
