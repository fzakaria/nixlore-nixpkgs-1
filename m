From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typo : pythonImportCheck instead of pythonImportsCheck
Date: Sat, 21 Dec 2024 15:04:16 +0000
Message-ID: <340809.c2558145966@nixpkgs.nixlore.dev>
In-Reply-To: <340809@nixpkgs.nixlore.dev>
References: <340809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340809#issuecomment-2558145966
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wish we used `lib.strings.levenshteinAtMost` or such to warn about typos in derivation attrs

Or at least had a CI check for things like this
