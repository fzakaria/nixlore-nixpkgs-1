From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: pass nativeBuildInputs to npmDeps (for patch phase)
Date: Fri, 21 Feb 2025 14:02:10 +0000
Message-ID: <383683.c2674631947@nixpkgs.nixlore.dev>
In-Reply-To: <383683@nixpkgs.nixlore.dev>
References: <383683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383683#issuecomment-2674631947
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for the PR! This looks good mostly. Perhaps could you cherry-pick this commit to https://github.com/NixOS/nixpkgs/pull/383648 and then apply another commit that will demonstrate how the change done here makes things easier for you?
