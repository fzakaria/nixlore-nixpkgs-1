From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 11 Apr 2024 06:44:49 +0000
Message-ID: <303286.c2049025168@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2049025168
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank The only thing regarding NixOS tests that should ideally be sorted before the next release is the situation regarding https://github.com/NixOS/nixpkgs/pull/303187 and https://github.com/NixOS/nixpkgs/pull/303150. 

Should be a minor thing but i consider it important.
Summary: NixOS integration tests work just fine on macOS, but currently they are marked as not supported by the `platform` list. Just need to resolve this.

update: this has been resolved via https://github.com/NixOS/nixpkgs/pull/303597
