From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.311.0 -> 2.312.0
Date: Mon, 22 Jan 2024 12:13:39 +0000
Message-ID: <281958.c1903879416@nixpkgs.nixlore.dev>
In-Reply-To: <281958@nixpkgs.nixlore.dev>
References: <281958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281958#issuecomment-1903879416
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW @newAM, you can use the update script to automate the update for the most part, including the updating of the dotnet dependencies. Just run the following in the `nixpkgs` root directory:

```ShellSession
./pkgs/development/tools/continuous-integration/github-runner/update.sh
```
