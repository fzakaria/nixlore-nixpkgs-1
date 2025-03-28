From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coqPackages.vscoq-language-server: exists in 24.11 but not in unstable?
Date: Fri, 28 Mar 2025 10:58:38 +0000
Message-ID: <391410.c2761003629@nixpkgs.nixlore.dev>
In-Reply-To: <391410@nixpkgs.nixlore.dev>
References: <391410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391410#issuecomment-2761003629
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the default `coqPackages` version to 9.0 may have been a bit rushed, given that some core packages like this one were not updated yet. In the context of the upcoming feature freeze (#393359), we should make sure that enough packages are compatible or revert the default version to 8.20.
