From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks.npmInstallHook: ignore rather than error for missing bin/man keys in package.json
Date: Wed, 06 Dec 2023 20:20:26 +0000
Message-ID: <272495.c1843628632@nixpkgs.nixlore.dev>
In-Reply-To: <272495@nixpkgs.nixlore.dev>
References: <272495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272495#issuecomment-1843628632
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense from an npm point of view to run a warning or the current error we generate is just a defect in nixpkgs and npm shouldn't care ?

Correct, it's a defect from our end and `npm` does not require that those be set
