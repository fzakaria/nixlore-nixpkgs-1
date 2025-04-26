From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit: pre-commit has an undeclared dependency on Git
Date: Sat, 26 Apr 2025 22:57:41 +0000
Message-ID: <402113.c2832701081@nixpkgs.nixlore.dev>
In-Reply-To: <402113@nixpkgs.nixlore.dev>
References: <402113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402113#issuecomment-2832701081
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be easy to add a wrapper to pre-commit that makes git available. But which git variant (gitMinimal / git / gitFull) should we use?
