From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thcrap-steam-proton-wrapper: init at 0-unstable-2024-04-03
Date: Sat, 06 Apr 2024 10:26:19 +0000
Message-ID: <301845.c2041041726@nixpkgs.nixlore.dev>
In-Reply-To: <301845@nixpkgs.nixlore.dev>
References: <301845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301845#issuecomment-2041041726
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8e0c692ce697dc588effaef6e7b517c64b19529a and 93efa69ec58fd4332bbfa66871ef61c8d686d331...99e296c41b4a5819636bdd9c20b14224dcfbb3ff are breaking [Commit conventions](https://github.com/NixOS/nixpkgs/blob/bc5ee2b8f8c1b6a0f1e80a103ccd77febe85f8cc/CONTRIBUTING.md#commit-conventions)

For 8e0c692ce697dc588effaef6e7b517c64b19529a

> - When adding yourself as maintainer in the same pull request, make a separate commit with the message `maintainers: add <handle>`.

For 93efa69ec58fd4332bbfa66871ef61c8d686d331...99e296c41b4a5819636bdd9c20b14224dcfbb3ff

> - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.

The last 4 commits: 93efa69ec58fd4332bbfa66871ef61c8d686d331...99e296c41b4a5819636bdd9c20b14224dcfbb3ff can be squashed into one and be reworded to `thcrap-steam-proton-wrapper: apply suggestions from code review`

Also reword 93efa69ec58fd4332bbfa66871ef61c8d686d331 to `thcrap-steam-proton-wrapper: add long description`

Edit: Ideally you could squash all commits (except 8e0c692ce697dc588effaef6e7b517c64b19529a) into 14a035d16cfbe53712c78f46880b9ff86691028a and reword 14a035d16cfbe53712c78f46880b9ff86691028a to `thcrap-steam-proton-wrapper: init at 0-unstable-2024-04-03`

Edit 2: It would also be nice if 8e0c692ce697dc588effaef6e7b517c64b19529a is the first commit and 14a035d16cfbe53712c78f46880b9ff86691028a is second one
