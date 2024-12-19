From: "Justin Wood" <me@ankhers.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix link to OTP compatibility matrix
Date: Thu, 19 Dec 2024 21:58:14 +0000
Message-ID: <366645.patch.737936028e41@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645/commits/737936028e41c24411233a7674a6a8564fd0c508
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Filip Vavera <github@sgiath.dev>
---
 pkgs/development/interpreters/elixir/1.18.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/1.18.nix b/pkgs/development/interpreters/elixir/1.18.nix
index 1941becbb350..0aa8ae59ffa5 100644
--- a/pkgs/development/interpreters/elixir/1.18.nix
+++ b/pkgs/development/interpreters/elixir/1.18.nix
@@ -2,7 +2,7 @@
 mkDerivation {
   version = "1.18.0";
   sha256 = "sha256-fT3J8h2uuJ+dSR58kwlUkN023yFlmTwq2/O12KbjJc4=";
-  # https://hexdocs.pm/elixir/1.17.3/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp
+  # https://hexdocs.pm/elixir/1.18.0/compatibility-and-deprecations.html#between-elixir-and-erlang-otp
   minimumOTPVersion = "25";
   escriptPath = "lib/elixir/scripts/generate_app.escript";
 }
