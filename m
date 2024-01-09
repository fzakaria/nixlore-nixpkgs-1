From: "timthelion" <timthelion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh PasswordAuthentication should default to "false"
Date: Tue, 09 Jan 2024 11:44:33 +0000
Message-ID: <279808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279808
X-GitHub-Login: timthelion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the openssh setting `PasswordAuthentication` defaults to `true` on my system. I believe that the relevant line is here https://github.com/NixOS/nixpkgs/blob/f7f4ca1a9c40721968fa604ff9cfe130c9ae0a46/nixos/modules/services/networking/ssh/lshd.nix#L67 this should be false as setting this to true is insecure in most cases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279808
