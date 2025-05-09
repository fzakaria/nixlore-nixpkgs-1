From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-macos: init at 1.29.2-2
Date: Fri, 09 May 2025 01:52:04 +0000
Message-ID: <405434.c2864866160@nixpkgs.nixlore.dev>
In-Reply-To: <405434@nixpkgs.nixlore.dev>
References: <405434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405434#issuecomment-2864866160
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you've already launched this app before using this package, you may need to run:

```
$ defaults delete com.github.xor-gate.syncthing-macosx Executable
```

As the path to the `syncthing` binary may be hardcoded there and point to the wrong directory see: https://github.com/syncthing/syncthing-macos?tab=readme-ov-file#override-syncthing-daeomon-executable-property-power-users-only
