From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Sat, 19 Apr 2025 23:27:07 +0000
Message-ID: <399316.c2816903837@nixpkgs.nixlore.dev>
In-Reply-To: <399316@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#issuecomment-2816903837
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be related to it, although it is a bit unconventional I'd advice updating the version to 0.2.1 instead of having the 0-unstable-2025-04-14, although I understand that would be a bit painful in the future to keep track of specially if the upstream maintainers never change the version and we keep using the 0-unstable naming for the versioning.

**Clearly that was my main idea and that was how the PR was done**, but the user @awwpotato  suggested **that I make those changes in order to get the PR approved**. You can check all this in the changes he requested as `resolved`.

**It doesn't make much sense to me either**, because if you even check the PR, there is an open issue requiring the project creator to start working with `releases` ([here the request](https://github.com/bahdotsh/wrkflw/issues/9)).
