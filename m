From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: castero
Date: Wed, 07 Aug 2024 18:00:27 +0000
Message-ID: <333019.c2274030039@nixpkgs.nixlore.dev>
In-Reply-To: <333019@nixpkgs.nixlore.dev>
References: <333019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333019#issuecomment-2274030039
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though hacky, the solution I've suggested gets the job done. As mention previously, the failure of the tests don't influence castero's functionality.

Disabling problematic tests is done a lot across nixpkgs. Since we know its still working when they are disabled it should be fine.
