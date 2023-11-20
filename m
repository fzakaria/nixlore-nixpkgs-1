From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docker: warn about changing storageDriver
Date: Mon, 20 Nov 2023 09:55:53 +0000
Message-ID: <268681.patch.a48aec72e075@nixpkgs.nixlore.dev>
In-Reply-To: <268681@nixpkgs.nixlore.dev>
References: <268681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268681/commits/a48aec72e0755ff2481bec783bf58cffdd7190a4
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add warning to the documentation of
`virtualisation.docker.storageDriver` that changing will cause any
existing containers and images to become inaccessible.

see:
https://docs.docker.com/storage/storagedriver/select-storage-driver/#check-your-current-storage-driver
---
[nixlore: this commit changes 38091 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/a48aec72e0755ff2481bec783bf58cffdd7190a4.patch
