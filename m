From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archisteamfarm: 7.0.0.11 -> 7.0.1.2
Date: Sat, 12 Dec 2026 18:38:08 +0000
Message-ID: <601463.patch.7d111b988122@nixpkgs.nixlore.dev>
In-Reply-To: <601463@nixpkgs.nixlore.dev>
References: <601463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601463/commits/7d111b98812220573031f54e5f432dd1299a427c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JustArchiNET/ArchiSteamFarm/compare/7.0.0.11...7.0.1.2

Changelog: https://github.com/JustArchiNET/ArchiSteamFarm/releases/tag/7.0.1.2
---
 pkgs/by-name/ar/archisteamfarm/deps.json   | 148 ++++++++++++---------
 pkgs/by-name/ar/archisteamfarm/package.nix |   4 +-
 2 files changed, 86 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/ar/archisteamfarm/deps.json b/pkgs/by-name/ar/archisteamfarm/deps.json
index 529341040154..4c30484c345b 100644
--- a/pkgs/by-name/ar/archisteamfarm/deps.json
+++ b/pkgs/by-name/ar/archisteamfarm/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.11.0",
-    "hash": "sha256-SOFaHl4oxbP3AHE1xH4hgXvmHGbGoMKs7W8HRaFTMC0="
+    "version": "1.11.1",
+    "hash": "sha256-QQa/iv0YTQXRBHJ/pAgmTmSDBFl1vcN0F3vU/G7NpA8="
   },
   {
     "pname": "CryptSharpStandard",
@@ -291,13 +291,13 @@
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "11.0.0",
-    "hash": "sha256-Y0VBsnnXsVmWEpo6O8PPBGwg0uW3mqxtRafN2ZNYIFI="
+    "version": "11.0.1",
+    "hash": "sha256-crrcWKjJZJPLWPFuIgLIUghRETAKK3FH4ToVEVSGQek="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "11.0.0",
-    "hash": "sha256-Fm4/udV5sOweUPr78tsdDUofa+7q83CnlnCNLasPeoA="
+    "version": "11.0.1",
+    "hash": "sha256-WkQaX7+rXwB2/tpV4Y7s5awCsyyOUpFgKsvNbA2IQKw="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -324,40 +324,50 @@
     "version": "11.0.0",
     "hash": "sha256-671tFJZwfnbsh+9TZh1lQW6T0VK7rwr9xuEluQVu6i8="
   },
+  {
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "11.0.1",
+    "hash": "sha256-xr3LHVxMCaOTxrn4R951GAuDbl/vgVo4CdB4fNXBVxk="
+  },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "11.0.0",
-    "hash": "sha256-JkEtdLlcdP1W95Zp1G+UGFg0X0yvGrmx24pCpraMLck="
+    "version": "11.0.1",
+    "hash": "sha256-uar9anjbQmV6MCCJMkBCkIZw13yLN1YDAVon7jYwzDk="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.CommandLine",
-    "version": "11.0.0",
-    "hash": "sha256-Z3YGstQyp3A8KSQdY3UVA6jYaW7P1n56i781aCjp1bY="
+    "version": "11.0.1",
+    "hash": "sha256-WuebytsQIUKrOADpq2eT4pTPUyhgm40nYrpgbN8l+FM="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
     "version": "11.0.0",
     "hash": "sha256-Dm12/9mbyC3r8skQYPagU9PWoQElhoPNYr5q5BH3Dho="
   },
+  {
+    "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
+    "version": "11.0.1",
+    "hash": "sha256-EQlOy79wkVFeI9jE+0A549zJZevrVtEvSsfPcpU+Rdk="
+  },
   {
     "pname": "Microsoft.Extensions.Configuration.FileExtensions",
-    "version": "11.0.0",
-    "hash": "sha256-ZNtNNv3NOzdlEWuSLrKeX6zg9bDoPfuTqOonreX9xPg="
+    "version": "11.0.1",
+    "hash": "sha256-y2yeZlERBOewFFpyXmdFXqSCsgEq/DhFGyWJby08OWI="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "11.0.0",
-    "hash": "sha256-b42q3Ku4qqvpBBYwMqoKzKcA+gnyVQbqZFFOqN1SlAY="
+    "version": "11.0.1",
+    "hash": "sha256-nySJniBb/uol8p1/2U6ydN3HM5tEhC9MBAqqjZhmWHI="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.UserSecrets",
-    "version": "11.0.0",
-    "hash": "sha256-tAUI6ddhmvsNFJl3Sj0FNC8Y3BTvvrtGzgy7VSXmh/4="
+    "version": "11.0.1",
+    "hash": "sha256-281Ez2g2K+a9jtqBr7T65eBCZJaCNlR6yo1ttsx3R8Q="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "11.0.0",
-    "hash": "sha256-TFlRVeUCPzcEZH2wYWZdvZNUxO3QmIP3dI7BnyRDY/U="
+    "version": "11.0.1",
+    "hash": "sha256-4HZbSrFdwkcVsAnoKHtzu/lfrquEm5QB7/R1lNiA7uk="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
@@ -366,83 +376,93 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "11.0.0",
-    "hash": "sha256-bYNpLl9EPjNZpKEKWJLJVmvBIoVAAk+nAImECnA/hfY="
+    "version": "11.0.1",
+    "hash": "sha256-vAdN9QU9I+SF3c8muAE5KP0l/gerOr6f+JCVuBzcUyg="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "11.0.0",
-    "hash": "sha256-3ep3iK+se6WHMLH8kI87ut6jgLFp57HCmujXtiTxqZY="
+    "version": "11.0.1",
+    "hash": "sha256-XgfuG/AKZugYLt2tMNw1nuskLAUUpW80czJEXg++zvE="
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "11.0.0",
-    "hash": "sha256-MLzCIE2cJ3VmYgWOlAxuZl1H6GtG3syqWthEeR/t5Ug="
+    "version": "11.0.1",
+    "hash": "sha256-9jb1nV78nmttLeaR4Fd5OZvMC47ZdvxsaoAV0K9FcV8="
   },
   {
     "pname": "Microsoft.Extensions.Hosting",
-    "version": "11.0.0",
-    "hash": "sha256-c65cPTPIXF3GkWcOmQzAHPIDR/MY+2LqZR+msXrqcYQ="
+    "version": "11.0.1",
+    "hash": "sha256-gT/KkhmC8PAhrtnqxzlsveQafFVlXzSlF1ecaGRyV0M="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
     "version": "11.0.0",
     "hash": "sha256-oT1Vzv1rJXi4xcQNWdjtp7g4xukeA/n7utd1pjFFhto="
   },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "11.0.1",
+    "hash": "sha256-5zBb2etiXydryfgelMZgtD5UvjRR3UtgAsvZFpvX/+c="
+  },
   {
     "pname": "Microsoft.Extensions.Logging.Configuration",
     "version": "11.0.0",
     "hash": "sha256-2W57ohN/0jhMVS7VgbDpGlL1nJKETcxv/vbRQRZGKk8="
   },
+  {
+    "pname": "Microsoft.Extensions.Logging.Configuration",
+    "version": "11.0.1",
+    "hash": "sha256-yE9pzE3YiyLHlqB/QW+y3g15TInWUAGcbIqI4IraS28="
+  },
   {
     "pname": "Microsoft.Extensions.Logging.Console",
-    "version": "11.0.0",
-    "hash": "sha256-KD6YZy1dfkiibadtaQCMZcgxOd/+eR3KB3jhs3n4oOw="
+    "version": "11.0.1",
+    "hash": "sha256-ow47QUOeeQsqdJd1tVi83VPkUwPnc5YcRBJUM7pKQb0="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Debug",
-    "version": "11.0.0",
-    "hash": "sha256-8qbv/3QiIOWQ7wFORq5hlsvSN+u1LZBw8erctQqm+jc="
+    "version": "11.0.1",
+    "hash": "sha256-FkxNvUo6wTUhTRimHGSjsQpGGJ/o7NqL4uDvZZlTzmE="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventLog",
-    "version": "11.0.0",
-    "hash": "sha256-2xuDVND0dPM+5c6RLptKvmn7ipcJUVhzs+OMmIT1r3E="
+    "version": "11.0.1",
+    "hash": "sha256-Q9J+ujRIcCcsTi5+DL83Q6238HSWuV7TiPiZEcyJKl8="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventSource",
-    "version": "11.0.0",
-    "hash": "sha256-PiZ48Q7zXUJ4kRIqq/jWYcRZUXaEpUWdmUWZqXS2+/Q="
+    "version": "11.0.1",
+    "hash": "sha256-Y54Oa5lL9QGUKyrwUnJrKMRBODea7PgDRQ8dLgY4Hac="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "11.0.0",
-    "hash": "sha256-/BL3lsMOiDomHIH8A8b3t1TkyLjyeL6XfFnQc5Ehe3U="
+    "version": "11.0.1",
+    "hash": "sha256-VpA9jGr2g09qKGxeq/DTl2/bDrC1BhwqJoGQTRPY6SU="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "8.23.0",
-    "hash": "sha256-zifppQ3IMcUZvypp0B7LLAShjGSf2jUReA3jRnTPC7s="
+    "version": "8.25.0",
+    "hash": "sha256-N+0/hasUF6fGSfxsy4PsWSoU91RFBrON9CqMVwgiA64="
   },
   {
     "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "8.23.0",
-    "hash": "sha256-R+IgPejqaH61agVBHOEP2eiieVbyrM7wTvKqLA24XZo="
+    "version": "8.25.0",
+    "hash": "sha256-MOj90SXhZEYOTAdPzySYr7rcamwe5pWH+1iXXXPQ/WA="
   },
   {
     "pname": "Microsoft.IdentityModel.Logging",
-    "version": "8.23.0",
-    "hash": "sha256-9Ho55VVVAsXmWuUQXKuGh83Gz6mO4uQR86Gnjb+SVSo="
+    "version": "8.25.0",
+    "hash": "sha256-ZqX/gDP6Lk2ARDxV5LkgqGfQBXecQtqhod88bctTyc4="
   },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "8.23.0",
-    "hash": "sha256-Tkkc4HFS/Fw6Z6jqUKuI8TSLGYutTs+r1mAvXuJQ6fc="
+    "version": "8.25.0",
+    "hash": "sha256-PiyWX/ox4jpK/dx3rRJc0PQWn9g/53cMLQJQfGBesuI="
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
-    "version": "11.0.0",
-    "hash": "sha256-+nrSjdu6tz8PtYMShxx1Y3rVNk3yrq+gqWyn2j1TRRs="
+    "version": "11.0.1",
+    "hash": "sha256-X/2bsVRjpGtyWgVcJHNr6Gmk+yooJ+jXfANdQS1DZ40="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
@@ -621,8 +641,8 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "3.3.0",
-    "hash": "sha256-ta+dJI+VpyQCdWbNVekRdD0uCUsxYtjin+Kvlvjlpdk="
+    "version": "3.4.4",
+    "hash": "sha256-rSLVfhvdzJJIJLpP+DfuZpAAi+fPK5KLgEoUpW7ZUMQ="
   },
   {
     "pname": "SteamKit2",
@@ -631,38 +651,38 @@
   },
   {
     "pname": "System.Composition",
-    "version": "11.0.0",
-    "hash": "sha256-SDDeFNcE1kpY5asNVaDuf4A7P7MJh+gBjry4zXm9SdA="
+    "version": "11.0.1",
+    "hash": "sha256-lK/BrcFUKBKq0ZdSsr9EEI4uRn7R3oc07l5nHYGWoag="
   },
   {
     "pname": "System.Composition.AttributedModel",
-    "version": "11.0.0",
-    "hash": "sha256-FfUWIPD01d5UPRF/uNV5Q0lBAllMpxZ5pzbzjrgr3bY="
+    "version": "11.0.1",
+    "hash": "sha256-+DmXL82XeeFJ9oFuUw5yiN2z+rJPsvngEknI15rc5uc="
   },
   {
     "pname": "System.Composition.Convention",
-    "version": "11.0.0",
-    "hash": "sha256-pM/HPWOuR6U/UsGX8IRmlUxMzMqAtYDpOqh/rGu5tXc="
+    "version": "11.0.1",
+    "hash": "sha256-7im3cadOsd81Nix6gahDB7h7GxtrrbDQNHnZ4vGAsQ4="
   },
   {
     "pname": "System.Composition.Hosting",
-    "version": "11.0.0",
-    "hash": "sha256-56zz6b8IF/FVhr8gn5jTHGFjg/0NwpIcDDKqMs5Hv2k="
+    "version": "11.0.1",
+    "hash": "sha256-QEIuje+PLeCA7DZppHRWNkePyjljbrybfrk9iwNzW9Y="
   },
   {
     "pname": "System.Composition.Runtime",
-    "version": "11.0.0",
-    "hash": "sha256-eVDkEO80DyG8V53FpeLcUAIrhdMbUe6wQjatadHJM7Q="
+    "version": "11.0.1",
+    "hash": "sha256-CBcJ+8r/ec1g6h3R26PNGyOMiwf9YXFP/7+tlNVmLpE="
   },
   {
     "pname": "System.Composition.TypedParts",
-    "version": "11.0.0",
-    "hash": "sha256-BIztveVZl3qFLu/D4XEHvyJj5RLLzANH6PgtUbG27BM="
+    "version": "11.0.1",
+    "hash": "sha256-4qmT5HTmN3mJiimD1g7kmD8/YORUWzMfLy3ZDjC+yIM="
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "11.0.0",
-    "hash": "sha256-Y89vBy8wkDqH9J1d5oQDNlcU6+YXPQOAI7LNbXVgU3Q="
+    "version": "11.0.1",
+    "hash": "sha256-Jjae0vsSbBY87OyFdcziRDpfwdUJmkowmq/RtBKSumo="
   },
   {
     "pname": "System.IO.Hashing",
@@ -671,8 +691,8 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "11.0.0",
-    "hash": "sha256-JkXREGxiyfsBR+i57HRyaJqnqATF5lYNlX2s8x9bs34="
+    "version": "11.0.1",
+    "hash": "sha256-AEj0WQ1rg9W6hEu/tw8N67WIFrnp0dZ05owM2eCIBZ8="
   },
   {
     "pname": "Tmds.DBus.Protocol",
diff --git a/pkgs/by-name/ar/archisteamfarm/package.nix b/pkgs/by-name/ar/archisteamfarm/package.nix
index 4d0cc17ed1ba..5c38571680b2 100644
--- a/pkgs/by-name/ar/archisteamfarm/package.nix
+++ b/pkgs/by-name/ar/archisteamfarm/package.nix
@@ -21,13 +21,13 @@ in
 buildDotnetModule rec {
   pname = "archisteamfarm";
   # nixpkgs-update: no auto update
-  version = "7.0.0.11";
+  version = "7.0.1.2";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
     repo = "ArchiSteamFarm";
     tag = version;
-    hash = "sha256-h8ovTyLB0qBQYcGZxAjJqFdRRGHHFUklqgWZIfRrBhc=";
+    hash = "sha256-6fxQrJKUt9VWeWSvrpRk2o8yWMV30nCDY7sr9czhl8s=";
   };
 
   dotnet-runtime = dotnetCorePackages.aspnetcore_11_0;
