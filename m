From: "Aadniz" <8147434+Aadniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/searxng: limiter.toml reference moved
Date: Tue, 15 Oct 2024 10:59:10 +0000
Message-ID: <348761.patch.4b440818278d@nixpkgs.nixlore.dev>
In-Reply-To: <348761@nixpkgs.nixlore.dev>
References: <348761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348761/commits/4b440818278da8d54bbd6326ce5f10c116a68611
X-GitHub-Login: Aadniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/searxng/searxng/commit/fd814aac863673047c46a9d80682415dae180969#diff-c33cdfa4503c019bc49259acad45fc0a895a127b20ae3ffefaa12b7c439d4aa2
---
 nixos/modules/services/networking/searx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 15bb097d23fd..0a3b104ede20 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -138,7 +138,7 @@ in
 
           ::: {.note}
           For available settings, see the SearXNG
-          [schema file](https://github.com/searxng/searxng/blob/master/searx/botdetection/limiter.toml).
+          [schema file](https://github.com/searxng/searxng/blob/master/searx/limiter.toml).
           :::
         '';
       };
