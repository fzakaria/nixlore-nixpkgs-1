From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv: don't depend on ffmpeg_4
Date: Sun, 03 Dec 2023 12:25:49 +0000
Message-ID: <271854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271854
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Just noticed that opencv depends on ffmpeg_4 which is pretty old by now. Please check whether it actually needs that.

@basvandijk @mdaiter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271854
