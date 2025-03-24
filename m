From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.14.7 -> 0.14.13
Date: Mon, 24 Mar 2025 11:06:46 +0000
Message-ID: <392628.c2747747300@nixpkgs.nixlore.dev>
In-Reply-To: <392628@nixpkgs.nixlore.dev>
References: <392628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392628#issuecomment-2747747300
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Codeowners CI failure seems to be spurious:
```
   (InternalException Network.Socket.recvBuf: resource vanished (Connection reset by peer)))
  
  /home/runner/work/_actions/cachix/cachix-action/0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad/node_modules/.pnpm/@actions+exec@1.1.1/node_modules/@actions/exec/lib/toolrunner.js:592
                  error = new Error(`The process '${this.toolPath}' failed with exit code ${this.processExitCode}`);
  ^
  Error: The process '/home/runner/.nix-profile/bin/cachix' failed with exit code 1
```
(https://github.com/NixOS/nixpkgs/actions/runs/14027900389/job/39269723312?pr=392628)
