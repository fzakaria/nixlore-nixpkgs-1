From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vscode-extensions.ms-vscode-remote.remote-ssh` fails on vscode insiders
Date: Tue, 07 Jan 2025 05:43:52 +0000
Message-ID: <371686.c2574437404@nixpkgs.nixlore.dev>
In-Reply-To: <371686@nixpkgs.nixlore.dev>
References: <371686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371686#issuecomment-2574437404
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a fix, but I need to sleep before testing it and sending a PR:

```
-    serverDir="$HOME/.vscode-server/bin/$COMMIT_ID"
+    serverDir="$VSCODE_AGENT_FOLDER/bin/$COMMIT_ID"
```
