From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ugrep: add meta.mainProgram
Date: Sun, 18 Feb 2024 00:30:53 +0000
Message-ID: <289633.c1950635096@nixpkgs.nixlore.dev>
In-Reply-To: <289633@nixpkgs.nixlore.dev>
References: <289633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289633#issuecomment-1950635096
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more notes about my review:
- While the `ugrep` binary also seems to be an output of this package, I can agree that `ug` should be the main program.
  From the project's page:
  > - `ug` is for interactive use, which loads an optional .ugrep configuration file with your preferences located in the working directory or home directory, `ug+` also searches pdfs, documents, e-books, image metadata
  > - `ugrep` for batch use like GNU grep without a .ugrep configuration file, `ugrep+` also searches pdfs, documents, e-books, image metadata
- The added tests seem to make sense (`ug --version` prints the version as expected); I haven't tried to run the tests, but we'll get the results once the CI passes.

(PS: This is my first time reviewing a PR on nixpkgs, let me know how I can improve!)
