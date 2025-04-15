From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: remove laalsaas from flyingcircus team
Date: Tue, 15 Apr 2025 09:38:48 +0000
Message-ID: <398814.patch.cfd81437f473@nixpkgs.nixlore.dev>
In-Reply-To: <398814@nixpkgs.nixlore.dev>
References: <398814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398814/commits/cfd81437f473d7d01ef2a970827bbd07578a014f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They have left the company, so they're not maintaining things in nixpkgs
for us, anymore.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5acd5be85586..e589432b4963 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -398,7 +398,6 @@ with lib.maintainers;
       leona
       osnyx
       ma27
-      laalsaas
     ];
     scope = "Team for Flying Circus employees who collectively maintain packages.";
     shortName = "Flying Circus employees";
