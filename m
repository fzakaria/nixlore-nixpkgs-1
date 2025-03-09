From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_dovecot_2.3.21.1_=E2=86=92_2.4.0?=
Date: Sun, 09 Mar 2025 16:17:08 +0000
Message-ID: <388262.c2708941425@nixpkgs.nixlore.dev>
In-Reply-To: <388262@nixpkgs.nixlore.dev>
References: <388262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388262#issuecomment-2708941425
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would probably a good place to add versioned packages, i.e. dovecot_2_3 and dovecot_2_4, at least for this upgrade. These changes are non-trivial and very likely people will need to change their config for it. Least we could do is not silently break it but have them explicitly change the version.
