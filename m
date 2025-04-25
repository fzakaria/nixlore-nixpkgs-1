From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Fri, 25 Apr 2025 08:50:27 +0000
Message-ID: <367769.c2829779373@nixpkgs.nixlore.dev>
In-Reply-To: <367769@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#issuecomment-2829779373
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moving tools into a separate output is a breaking change, consider adding a changelog entry.

@katexochen 

The output was changed in https://github.com/NixOS/nixpkgs/commit/df2df4c3a61bb110694e00cde38d871c7761bc0. In this PR we are stopping including some binaries that were misleading to the user, as they look like wrappers, when they are not.

The commit that did the output separation has been in `24.11` already. Do you still think we should add a changelog? Or do you mean a changelog for the missing binaries? These binaries that we stopped including were useless for our users, as they serve the purpose of configuring the host (that we do automatically at the NixOS level.)
