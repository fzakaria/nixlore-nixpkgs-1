From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-runner: 1.6.1 -> 1.8.0
Date: Sun, 13 Apr 2025 20:58:08 +0000
Message-ID: <398130.r2762842045@nixpkgs.nixlore.dev>
In-Reply-To: <398130@nixpkgs.nixlore.dev>
References: <398130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398130#pullrequestreview-2762842045
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks !

It seems to works

---

When i run `nix-update vscode-runner --use-update-script`, i have only `package.nix` that is updated

I suppose that you did manual stuff to update `pubspec.lock.json`, right ?

Which command did you do ?

What do you think about adding this command to `passthru.updateScript` ?

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
