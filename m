From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: make deterministic and clean up
Date: Tue, 19 Mar 2024 10:23:51 +0000
Message-ID: <294968.c2006715569@nixpkgs.nixlore.dev>
In-Reply-To: <294968@nixpkgs.nixlore.dev>
References: <294968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294968#issuecomment-2006715569
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there were some extra (mac-only?) metadata files generated while building. These also have a `.jar` extension, so the hook gets confused. I removed these, as I don't think they are required for running the program.
