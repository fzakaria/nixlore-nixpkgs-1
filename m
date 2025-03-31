From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 09:09:45 +0000
Message-ID: <393359.c2765621097@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2765621097
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fluent-bit is currently kinda broken on unstable and needs to be probably rolled back to 3.2.6 or need to wait for an upstream fix to land in time. I'll make either move before the feature freeze ideally https://github.com/NixOS/nixpkgs/pull/395128
