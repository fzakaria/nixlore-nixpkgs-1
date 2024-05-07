From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Tue, 07 May 2024 21:40:07 +0000
Message-ID: <309937.c2099355336@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2099355336
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making a PR! You will need to rebase so you can comply with the [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)

In your case please squash d49b7d30f35aeabdb6bc0617a09a7bf29d50ecbe 7fed93b6e68f92ede655b9bb8319b9fdb8ac1376 9d16a5fb3c26655257d84b53b3bf0a05894878ae into bb280d1bc87504ad13b77d434abe62af3996023c and reword bb280d1bc87504ad13b77d434abe62af3996023c to `brickstore: init at 0-unstable-2024-05-02`

As well adding yourself as maintainer should be separate commit and in your case should be titled `maintainers: add legojames`

EDIT: Please move your package to `pkgs/by-name` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) and reword your PR title to `brickstore: init at 0-unstable-2024-05-02`
