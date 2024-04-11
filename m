From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: Add optional global read capability
Date: Thu, 11 Apr 2024 13:12:44 +0000
Message-ID: <303253.c2049666239@nixpkgs.nixlore.dev>
In-Reply-To: <303253@nixpkgs.nixlore.dev>
References: <303253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303253#issuecomment-2049666239
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> backup files owned by other users without the need to run as root

This still feels like a security nightmare. Since everyone on the machine (even nobody), would be able to read the sensitive files of other users.
