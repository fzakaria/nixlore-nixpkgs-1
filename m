From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Mon, 25 Nov 2024 16:11:03 +0000
Message-ID: <355753.c2498444614@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2498444614
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-355753-to-release-24.11 origin/release-24.11
cd .worktree/backport-355753-to-release-24.11
git switch --create backport-355753-to-release-24.11
git cherry-pick -x 06ac81f61c82ffa40d14ab48fe560bf7602033b4 ca2a33dfba1674e8f4278b24e78e16eea29c49b5 6bed24773e134d7427a48cfdb856665f5f4b3c05 ddd08e404f21d39ae6592ae359f416e7b0fd8462 42d69ab59a80edf0c79b112f7a9b6dd86858c2cd d2d56972fc89f280233f86184a69bc995866ae6a 003135da3224fc76cff37045891ef4b05712741d f9cb431d6d858665c2497eb58072d92e8eb871be 97318b96d6d093ba93b825b03b065fb3d07ad1c4 193378ead289f55648c17b84226827bfcc21e5e2 4219a941581cd45d1b86c6af974be51d041d10cd aa0289eda408174dc490a729ed77d6542ec2e49d d9f506c5c35456ea5e49a5ab91593e8c2caf0937 bcd669f23f863c223e8fabcf19c595cedcedf921 5b462ef57a789729df844667d5257044688c6686 6e919bf975ce6e43f2fcb1ef63a5ce565cfda50d 112a4c48c609b7d1ba72c4d3f9000a2e8cba93e4 bfaca46529ff6590600e6df3b376e88cf7c0c9e3 e3736259f7c94971d95f975f720bcb47e3a18a14 9fb173da9421094875609cd6fd5ec98a7d48da05 3d38ecca0ceadf29599b892ac556fb6602ca1892 845066f50e082bf13ee122bb209bd24e332708c8 aa319c6f1e150efc6c21326979d40088c28564a1 0a5c33f88babc47401cf68042b4b2cc8102e561a f2da78e1be67b0c3915c5a84c96fbcf7e104227c df4effe419dc16d02329973f1db97e10e5394d6f 24570a33b5021fe1f7df7a94502bd9865fb55b3f 9c88243f6dc7615153202e6b7202c241563787c1 fd3d60b2edbb0333c8ae925d053cf56d0438c379
```
