From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/apparmor: fix test baseline
Date: Fri, 14 Mar 2025 16:35:56 +0000
Message-ID: <389866.c2725201250@nixpkgs.nixlore.dev>
In-Reply-To: <389866@nixpkgs.nixlore.dev>
References: <389866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389866#issuecomment-2725201250
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt this should fix the broken tests you were noticing. And it should not even have merge conflicts with `handleTest` vs `runTest` as this is a different file.
