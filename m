From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchedMavenDeps: support proxy and custom cacerts
Date: Tue, 07 Oct 2025 15:13:19 +0000
Message-ID: <420608.c3377378105@nixpkgs.nixlore.dev>
In-Reply-To: <420608@nixpkgs.nixlore.dev>
References: <420608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420608#issuecomment-3377378105
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420608-to-release-25.05 origin/release-25.05
cd .worktree/backport-420608-to-release-25.05
git switch --create backport-420608-to-release-25.05
git cherry-pick -x f8b6b6f512bb579d11be6a9d92ea2565641c4b08 c6d583c3da526f49324d1b34bbad921a2438f9cd 554b465bac817aaacc16add43936efa9bec03068 cd931bff240f5dd9425ab5680bca4357f329820d
```
