From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.httpgd: Marked as broken
Date: Thu, 10 Jul 2025 07:33:11 +0000
Message-ID: <423967.c3056067815@nixpkgs.nixlore.dev>
In-Reply-To: <423967@nixpkgs.nixlore.dev>
References: <423967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423967#issuecomment-3056067815
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the trouble. I'll close this now as there are issues in the httpgd source (e.g. https://github.com/nx10/httpgd/issues/218) that likely caused the Hydra build to fail and therefore caused the broken flag. Although I do not understand how this works, I will rtfm now.
