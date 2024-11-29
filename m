From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: add desktop entries
Date: Fri, 29 Nov 2024 16:31:21 +0000
Message-ID: <359534.c2508119581@nixpkgs.nixlore.dev>
In-Reply-To: <359534@nixpkgs.nixlore.dev>
References: <359534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359534#issuecomment-2508119581
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the resulting .desktop file has:
```
Exec=dbgate --name dbgate --no-sandbox %U
```

is `--no-sandbox` intended? the app launches fine without that for me, but maybe that's required for launching it as a file handler (e.g. from a file browser).

would be better to have a fully-qualified store path in the `Exec` line as well.

neither of these are blockers though.
