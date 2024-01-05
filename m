From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Fri, 05 Jan 2024 13:40:35 +0000
Message-ID: <262152.c1878676416@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1878676416
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is bazel7 in nixpkgs missing the [action_env patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/bazel_6/actions_path.patch) that exists in bazel6? I seem to be hitting the case that was solved in bazel 6 by https://github.com/NixOS/nixpkgs/pull/146389 after upgrading to bazel7, where `build --action_env=PATH=/nix/store/...coreutils:/nix/store/...stuff` isnt being propagated to `ctx.action.run`
