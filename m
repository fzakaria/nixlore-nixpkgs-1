From: "Amelia Hamilton" <AmeliaHamilton@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] updated literalExample to literalExpression
Date: Tue, 22 Oct 2024 11:41:29 +0000
Message-ID: <350465.patch.397f7d66ab2c@nixpkgs.nixlore.dev>
In-Reply-To: <350465@nixpkgs.nixlore.dev>
References: <350465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350465/commits/397f7d66ab2c19fd7c79a35dc073935c8e8b36ba
X-GitHub-Login: OnMoGa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index e32aec081a2e..e6ee43113a03 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -64,7 +64,7 @@ in {
       plugins = mkOption {
         type = with types; listOf (either str package);
         default = [ "httprpc" ];
-        example = literalExample ''[ "httprpc" "data" "diskspace" "edit" "erasedata" "theme" "trafic" ]'';
+        example = literalExpression ''[ "httprpc" "data" "diskspace" "edit" "erasedata" "theme" "trafic" ]'';
         description = ''
           List of plugins to enable. See the list of <link xlink:href="https://github.com/Novik/ruTorrent/wiki/Plugins#currently-there-are-the-following-plugins">available plugins</link>. Note: the <literal>unpack</literal> plugin needs the nonfree <literal>unrar</literal> package.
           You need to either enable one of the <literal>rpc</literal> or <literal>httprpc</literal> plugin or enable the <xref linkend="opt-services.rutorrent.nginx.exposeInsecureRPC2mount"/> option.
