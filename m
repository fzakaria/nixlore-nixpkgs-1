From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Sat, 07 Sep 2024 05:58:44 +0000
Message-ID: <340011.c2335062046@nixpkgs.nixlore.dev>
In-Reply-To: <340011@nixpkgs.nixlore.dev>
References: <340011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340011#issuecomment-2335062046
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently one `maintainers: add rrrodzilla` commit, but there should be two: `maintainers: add rrrodzilla` (maintainer-list.nix) and `autogluon: init at 1.1.1` (package.nix)

Correct commit order (`maintainers: add ...` made before `...: init at ...`):
![2024-09-07-055338_hyprshot](https://github.com/user-attachments/assets/87795b3b-8c87-4317-b506-ef7880005098)
