From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 01 Jun 2025 12:52:01 +0000
Message-ID: <410846.c2927189591@nixpkgs.nixlore.dev>
In-Reply-To: <410846@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#issuecomment-2927189591
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you again @GaetanLepage for the thorough review. Really appreciated.
> 
> For reference, is there a recommended linter. I know there are lists of linters for nix that offer various capabilities. but to catch all these style issues, e.g. missing the changelog, or ordering inputs etc. or prefer dependencies over buitlInputs ... To save reviewers time.

Unfortunately, the recommendations I made are not officially documented and are not implemented in any linter. This is why I didn't mark them as "blocking" for the merge.
They are recommendations based on my experience in nixpkgs and my motivation to keep the code base consistent.
