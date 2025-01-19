From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sun, 19 Jan 2025 22:54:18 +0000
Message-ID: <296769.r2561108840@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#pullrequestreview-2561108840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pointing out how the fixed points change; see review comments

+1 fixpoints: `encapsulate`
-1 fixpoints: `callPackage`
-1 fixpoints: `mkDerivation`

for a total change of -1 accidentally individually overridable things
