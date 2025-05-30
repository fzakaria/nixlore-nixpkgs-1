From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: handleTest -> runTest, batch 1
Date: Fri, 30 May 2025 21:23:05 +0000
Message-ID: <410569.c2923527896@nixpkgs.nixlore.dev>
In-Reply-To: <410569@nixpkgs.nixlore.dev>
References: <410569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410569#issuecomment-2923527896
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims f34483be5ee2418a563545a56743b7b59c549935 `nixosTests: handleTest -> runTest, batch 1` broke the eval of `discourse.discourseAllPlugins.tests`. Attempted at fixing it as:
- https://github.com/NixOS/nixpkgs/pull/412479
