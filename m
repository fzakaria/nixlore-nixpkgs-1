From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.40.1->0.41.1
Date: Tue, 01 Apr 2025 17:14:24 +0000
Message-ID: <394677.c2770074809@nixpkgs.nixlore.dev>
In-Reply-To: <394677@nixpkgs.nixlore.dev>
References: <394677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394677#issuecomment-2770074809
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
     > Running phase: installCheckPhase
       > substituteStream() in derivation kitty-0.41.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'kitty_tests/file_transmission.py')
       > substitute(): ERROR: file 'kitty_tests/test_ssh_connection_data.py' does not exist
       For full logs, run 'nix log /nix/store/ps7l8r1mfk45wwhp5dk3bk0zhnaz22fv-kitty-0.41.0.drv'.
```
