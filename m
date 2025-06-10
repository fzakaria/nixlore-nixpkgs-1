From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: add darwin to platforms for non darwin platforms
Date: Tue, 10 Jun 2025 02:16:04 +0000
Message-ID: <412303.c2957491656@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303#issuecomment-2957491656
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What am I missing?

```shell
$ nix eval .#podman-desktop.meta --json | jq
{
  "available": true,
  "broken": false,
  "changelog": "https://github.com/containers/podman-desktop/releases/tag/v1.19.1",
  "description": "Graphical tool for developing on containers and Kubernetes",
  "homepage": "https://podman-desktop.io",
  "insecure": false,
  "license": {
    "deprecated": false,
    "free": true,
    "fullName": "Apache License 2.0",
    "redistributable": true,
    "shortName": "asl20",
    "spdxId": "Apache-2.0",
    "url": "https://spdx.org/licenses/Apache-2.0.html"
  },
  "mainProgram": "podman-desktop",
  "maintainers": [
    {
      "email": "ihar.hrachyshka@gmail.com",
      "github": "booxter",
      "githubId": 90200,
      "name": "Ihar Hrachyshka"
    },
    {
      "email": "me+nixpkgs@panda2134.site",
      "github": "panda2134",
      "githubId": 7239200,
      "name": "panda2134"
    }
  ],
  "maintainersPosition": {
    "column": 5,
    "file": "/nix/store/imwsb25d173724pw8rwhymmk8vci0r78-source/pkgs/by-name/po/podman-desktop/package.nix",
    "line": 155
  },
  "name": "podman-desktop-1.19.1",
  "outputsToInstall": [
    "out"
  ],
  "platforms": [
    "x86_64-darwin",
    "x86_64-linux",
    "armv7l-linux",
    "aarch64-linux",
    "aarch64-darwin"
  ],
  "position": "/nix/store/imwsb25d173724pw8rwhymmk8vci0r78-source/pkgs/by-name/po/podman-desktop/package.nix:151",
  "unfree": false,
  "unsupported": false
}
```
