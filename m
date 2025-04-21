From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] dotnet: implement autoPatchcilHook
Date: Mon, 21 Apr 2025 23:13:17 +0000
Message-ID: <400678.c2819681796@nixpkgs.nixlore.dev>
In-Reply-To: <400678@nixpkgs.nixlore.dev>
References: <400678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400678#issuecomment-2819681796
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry-pick CI check is complaining about 2 commits. They are different because of the following reasons:

| Original | Backport | Reason |
|:--------:|:--------:|:-------|
| 84aa2c4d8e51ce0e3d5080702cc3d538fb72930e | 6827c45ff41631b673ea225484cd0128f9365b14 | File is different between master and 24.11. Had to move the definition around, but everything is identical. |
| e2d963b9f681f6068704c28ac8babb1ae8276427 | 5732c0f6dbcc884867724c9de71e63651810ccf3 | The `redirects.json` file doesn't exist in 24.11 so I had to remove it. |
