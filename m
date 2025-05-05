From: "John Locke" <john@freelock.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] feat(perl-packages): Add specific LocaleCLDRLocales packages
Date: Mon, 05 May 2025 17:22:31 +0000
Message-ID: <404421.patch.5281c3248e89@nixpkgs.nixlore.dev>
In-Reply-To: <404421@nixpkgs.nixlore.dev>
References: <404421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404421/commits/5281c3248e896edac8b90987caa134bea33fb516
X-GitHub-Login: freelock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 378 +++++++++++++++++++++++++++++++
 1 file changed, 378 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5c8e9ac1111b..fe2dad557c94 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19290,6 +19290,384 @@ with self;
     };
   };
 
+  LocaleCLDRLocalesAr = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Ar";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Ar-v0.46.0.tar.gz";
+      sha256 = "04sbjh38gh0qhl1rzqs52ix6hjw6sbrlh04bnpd36d8fwmzi29wv";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Ar locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesBg = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Bg";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Bg-v0.46.0.tar.gz";
+      sha256 = "1qj9dzna6ycaqfwd1qr4xhi0lmbxi4p6vdx710z29pin2a717k20";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Bg locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesCa = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Ca";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Ca-v0.46.0.tar.gz";
+      sha256 = "1l7v0a1qcbp6f6swr8q80y9j3pwy8xw3j60s0xzskcjkvszcvi9v";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Ca locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesCs = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Cs";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Cs-v0.46.0.tar.gz";
+      sha256 = "0y1qbkhyrac9v58nnbw2211ks36i50jl3z25n8idygpycbh34zni";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Cs locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesDa = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Da";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Da-v0.46.0.tar.gz";
+      sha256 = "0ki0j7ly2fbgkfxbgc99ziqlkmq0a3z2xpvzhqzz6rhj2vng6klp";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Da locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesDe = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-De";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-De-v0.46.0.tar.gz";
+      sha256 = "0rbrkqa502y63nsgww3c1z1ysvgwkcrirnzzy1ym1q1z1idmq7mz";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the De locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesEl = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-El";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-El-v0.46.0.tar.gz";
+      sha256 = "10ls1cpyi0gkykm67i70gkzimwwly5l1p0g9zkg5lwlk30ibwvr4";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the El locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesEn = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-En";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-En-v0.46.0.tar.gz";
+      sha256 = "0lcp364ns3dj7ggd90w0rhkfdgwps78x1dh8g13gwppzysq5y431";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the En locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesEs = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Es";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Es-v0.46.0.tar.gz";
+      sha256 = "094mis7wgir5f9d3nsx0wvq759zs3svd8i05r1rphfxdyq0m513m";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Es locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesEt = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Et";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Et-v0.46.0.tar.gz";
+      sha256 = "0khin62c036vqbqn6v12pgb4n3mlshwgjyvh3dw9jzc8xziwmpnk";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Et locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesFi = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Fi";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Fi-v0.46.0.tar.gz";
+      sha256 = "173a2yphbk0dq90nig9rchwsvdlkpk4d9gravrm6kgzz033kq9bj";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Fi locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesFr = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Fr";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Fr-v0.46.0.tar.gz";
+      sha256 = "02b4r3fli897b40y16bm6izzsav17nc8fy01jd0cy9zq02d9n97m";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Fr locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesHu = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Hu";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Hu-v0.46.0.tar.gz";
+      sha256 = "1k1zkbbvc4yayz4q7qbrjdnr53gg3ayjc1l8si6789549cnbwq3x";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Hu locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesId = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Id";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Id-v0.46.0.tar.gz";
+      sha256 = "0cfb7n88kvp9qxwmvmk7gwh8gby9d3fq4axrhv8k1nfq7vv7p2zz";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Id locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesIs = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Is";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Is-v0.46.0.tar.gz";
+      sha256 = "12mi9kcv51h74ahm0c0sl2hff10yr32yrdzxh2ivpv9jidi4qv58";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Is locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesIt = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-It";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-It-v0.46.0.tar.gz";
+      sha256 = "04f24zfhg25ccrkpaj4dx41s5x2ckgh6nmzfy3df32l3lwdrdqhj";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the It locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesLt = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Lt";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Lt-v0.46.0.tar.gz";
+      sha256 = "1lllzgjzi37ar0s0b7jqvfqrcqqyxac4pgq6wbaf6s3s3d9lz1jv";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Lt locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesMs = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Ms";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Ms-v0.46.0.tar.gz";
+      sha256 = "121f4m5hz4bhhavhrvzl22zkwpcrxh7cb8i37wr689qs1q8sr4bz";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Ms locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesNb = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Nb";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Nb-v0.46.0.tar.gz";
+      sha256 = "0xcf8p0ha6zbf65d7nf2a9cx78mfb17i011lqmsb8j2ry5ihxdnv";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Nb locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesNl = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Nl";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Nl-v0.46.0.tar.gz";
+      sha256 = "196gx0r4d4lsifhhcrbbrqarjcwv9iad8c5r9cw2zbk45xdkh03a";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Nl locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesPl = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Pl";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Pl-v0.46.0.tar.gz";
+      sha256 = "07ickr23wq6v95838mn795qc9m9iznx63v25yczg25w3dw65725n";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Pl locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesPt = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Pt";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Pt-v0.46.0.tar.gz";
+      sha256 = "13n53v1hyv5dlmfbwv0844s78js8div8dpm895grq9g7pqf6nd0w";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Pt locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesRu = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Ru";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Ru-v0.46.0.tar.gz";
+      sha256 = "19nyv65r4aq6ri1k3npzrlwlfl6ggs29fif8jdanpyqbd5hifpjj";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Ru locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesSv = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Sv";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Sv-v0.46.0.tar.gz";
+      sha256 = "0acdjz3n29x9i6qz99bh9mdgif8y217j2ivylvddry6cyhsljxvj";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Sv locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesTr = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Tr";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Tr-v0.46.0.tar.gz";
+      sha256 = "1614ahdzwfqc7qws08rxm1axx1dms0540asm5pj13hbr86s7cdk7";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Tr locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesUk = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Uk";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Uk-v0.46.0.tar.gz";
+      sha256 = "0l0my33c0a1h727qb89kh2fmjrxfhdhg4rhlrvmamh6x1jnv2ap2";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Uk locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LocaleCLDRLocalesZh = buildPerlPackage {
+    pname = "Locale-CLDR-Locales-Zh";
+    version = "0.46.0";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JG/JGNI/Locale-CLDR-Locales-Zh-v0.46.0.tar.gz";
+      sha256 = "1igh5qna28ccym6z5i18kx9vc2kavi49agkd2rkh6r3xsl3q3c53";
+    };
+    propagatedBuildInputs = [ LocaleCLDR ];
+    meta = with lib; {
+      description = "CLDR data for the Zh locale";
+      license = with licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   LocaleCodes = buildPerlPackage {
     pname = "Locale-Codes";
     version = "3.76";
