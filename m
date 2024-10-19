From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: use correct version for meta.changelog
Date: Sat, 19 Oct 2024 17:58:12 +0000
Message-ID: <349756.r2379654293@nixpkgs.nixlore.dev>
In-Reply-To: <349756@nixpkgs.nixlore.dev>
References: <349756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349756#pullrequestreview-2379654293
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for cleaning it up. I am still new to nix, appreciate it.

The changelog is correct now.

```
$ nix eval -I nixpkgs=. --json '.#podman-desktop.meta'
warning: Git tree '/private/tmp/nixpkgs' is dirty
{"available":true,"broken":false,"changelog":"https://github.com/containers/podman-desktop/releases/tag/v1.13.2","description":"A graphical tool for developing on containers and Kubernetes","homepage":"https://podman-desktop.io","insecure":false,"license":{"deprecated":false,"free":true,"fullName":"Apache License 2.0","redistributable":true,"shortName":"asl20","spdxId":"Apache-2.0","url":"https://spdx.org/licenses/Apache-2.0.html"},"mainProgram":"podman-desktop","maintainers":[{"email":"ihar.hrachyshka@gmail.com","github":"booxter","githubId":90200,"name":"Ihar Hrachyshka"},{"email":"me+nixpkgs@panda2134.site","github":"panda2134","githubId":7239200,"name":"panda2134"}],"name":"podman-desktop-1.13.2","outputsToInstall":["out"],"platforms":["x86_64-darwin","x86_64-linux","armv7l-linux","aarch64-linux","aarch64-darwin"],"position":"/nix/store/5npa3l2b0wwgvjbd80a3kgxcsqvqxr40-source/pkgs/applications/virtualization/podman-desktop/default.nix:111","unfree":false,"unsupported":false}
```

Reviewed-by: booxter <booxter@users.noreply.github.com>
