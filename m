From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.ms-toolsai.jupyter:_2023.2.10?= =?utf-8?q?00411022_=E2=86=92_2023.11.1003402403?=
Date: Tue, 16 Jan 2024 14:21:45 +0000
Message-ID: <272587.c1893843543@nixpkgs.nixlore.dev>
In-Reply-To: <272587@nixpkgs.nixlore.dev>
References: <272587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272587#issuecomment-1893843543
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it for a while, I deleted my previous comments as they were a bit flawed. Still, a few things.

First, this probably shouldn't be a draft. This is only a minor revision change, in addtion to it being unusable without this update. I couldn't get jupyter notebooks to work in vscode unless I update the extension.

Second, the patch as is produces a hash mismatch on my system. It should be: `sha256-d3pzdQ/o9RHhVPRvvjKfJ98DQtNfO4JRrZVKHdY7alM=`
