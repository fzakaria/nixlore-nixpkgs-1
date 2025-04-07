From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-python.debugpy: [error] Activating extension ms-python.debugpy failed
Date: Mon, 07 Apr 2025 07:25:54 +0000
Message-ID: <394692.c2782279943@nixpkgs.nixlore.dev>
In-Reply-To: <394692@nixpkgs.nixlore.dev>
References: <394692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394692#issuecomment-2782279943
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems that this issue is happening with a couple of other plugins:

### GitHub Copilot

```
[error] Error: EACCES: permission denied, copyfile '/nix/store/a5q94k42s2q6zd0b6a1vf756zyjr8wmd-vscode-extension-github-copilot-chat-0.26.2025030506/share/vscode/extensions/github.copilot-chat/dist/copilotDebugCommand.js' -> '/Users/xxx/Library/Application Support/Code/User/globalStorage/github.copilot-chat/debugCommand/copilotDebugCommand.js'
    at Object.copyFile (node:internal/fs/promises:625:10)
    at gF.fillStoragePath (/nix/store/a5q94k42s2q6zd0b6a1vf756zyjr8wmd-vscode-extension-github-copilot-chat-0.26.2025030506/share/vscode/extensions/github.copilot-chat/dist/extension.js:954:2514)
    at gF.registerEnvironment (/nix/store/a5q94k42s2q6zd0b6a1vf756zyjr8wmd-vscode-extension-github-copilot-chat-0.26.2025030506/share/vscode/extensions/github.copilot-chat/dist/extension.js:954:1270)
```
