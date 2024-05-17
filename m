From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: fix build for darwin
Date: Fri, 17 May 2024 08:30:16 +0000
Message-ID: <311395.c2117024645@nixpkgs.nixlore.dev>
In-Reply-To: <311395@nixpkgs.nixlore.dev>
References: <311395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311395#issuecomment-2117024645
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient , @wineee : I am one of the GEOS maintainers in nixpkgs and I just noticed this PR. 

1. I am wondering why I wasn't even notified for review of this PR. Did you wait for all CI jobs to pass ?

2. Also, I am not sure about the change itself. How package `ngspice` which is "The Next Generation Spice (Electronic Circuit Simulator)" relates to GEOS ?

3. I am not aware of any Darwin build issues. Are you able to point me to the relevant build log ?
