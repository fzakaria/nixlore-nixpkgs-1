From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_protobuf=5F31_31.0_=E2=86=92_31.1?=
Date: Thu, 12 Jun 2025 15:19:53 +0000
Message-ID: <416139.c2967269204@nixpkgs.nixlore.dev>
In-Reply-To: <416139@nixpkgs.nixlore.dev>
References: <416139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416139#issuecomment-2967269204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`protobuf` updates lead to numerous rebuilds. As such, they are merged to the `staging` branch.
For instance, the `31.0 -> 31.1` update happened in https://github.com/NixOS/nixpkgs/pull/411854.

You now need to wait for it to propagate to `master`: https://nixpkgs-tracker.ocfox.me/?pr=411854
