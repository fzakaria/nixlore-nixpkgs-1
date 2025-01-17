From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: add remote_server
Date: Fri, 17 Jan 2025 13:43:20 +0000
Message-ID: <370017.c2598397185@nixpkgs.nixlore.dev>
In-Reply-To: <370017@nixpkgs.nixlore.dev>
References: <370017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370017#issuecomment-2598397185
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Can you add~~
```nix
passthru = {
  tests = {
    withRemoteServer = zed-editor.override { buildRemoteServer = true; };
  };
};
```

EDIT: useless as the feature is opt-out.
