From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: add remote_server
Date: Fri, 17 Jan 2025 15:03:09 +0000
Message-ID: <370017.r2559244718@nixpkgs.nixlore.dev>
In-Reply-To: <370017@nixpkgs.nixlore.dev>
References: <370017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370017#pullrequestreview-2559244718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion (in `passthru`):
```nix
tests = {
  remoteServerVersion = testers.testVersion {
    package = zed-editor.remote_server;
    command = "zed-remote-server-stable-${version} version";
  };
};
```
