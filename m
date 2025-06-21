From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: victorametrics: split victorialogs from metrics
Date: Sat, 21 Jun 2025 09:11:48 +0000
Message-ID: <418673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418673
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

victorialogs seems to have it's own release schedule: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.24.0-victorialogs

It would be nice to split it into its own package, so we don't have random development revisions for it, but release versions.

@yorickvP @ivan @leona-ya @Shawn8901 @ryan4yin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418673
