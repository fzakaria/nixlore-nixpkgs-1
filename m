From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build Agda with debug printing?
Date: Sat, 06 Jan 2024 12:04:20 +0000
Message-ID: <279147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279147
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agda 2.6.4.1 [introduced](https://hackage.haskell.org/package/Agda-2.6.4.1/changelog) a `debug` configure flag that controls whether debug printing (with `-v`) is enabled (previously it was always enabled).

Should we enable this? I am leaning strongly towards "yes" as I use debug printing quite often and it would suck to have to rebuild Agda.

cc @abbradar @iblech @turion @laMudri @alexarice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279147
