From: "tgi74" <tgi74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Sat, 04 Nov 2023 09:07:51 +0000
Message-ID: <264799.c1793389989@nixpkgs.nixlore.dev>
In-Reply-To: <264799@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#issuecomment-1793389989
X-GitHub-Login: tgi74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have split the make calls to different phases to better reflect what they are actually doing.
I also have overridden HOME in make flags rather than `export`ing it to ease up readability.
