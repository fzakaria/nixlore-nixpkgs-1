From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 16 Feb 2024 10:49:33 +0000
Message-ID: <287497.c1948163654@nixpkgs.nixlore.dev>
In-Reply-To: <287497@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#issuecomment-1948163654
X-GitHub-Login: dev-nis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect `qtdeclarative` to depend on `qtbase`, so I'm not sure if this really fixes the situation, but I guess there's no harm in removing it.

Well, seems like you were right:
`       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/p04f3nsmny20v3pbxxklaixjzdglqkk7-qtbase-6.6.2.drv'.
error: 1 dependencies of derivation '/nix/store/y5lfmi3v3q0kp745d4bqmfq74qjfnksj-qttools-6.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8ay1bs25mlvwpsli5yrz3zadjhwzcq9k-qttranslations-6.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vlg6q8z96frv0kgk4538icqrhp3qn9kl-qtbase-6.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ajw3rn9jkd4irs1j4f31ihn2ny09zs6i-qtlanguageserver-6.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bbfraxbls9afv2k8nlsasxvxp4g7xvg7-qtshadertools-6.6.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/cv8fy0ivd71wna8fjzp07insgzcw8sl2-qtdeclarative-6.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5npx9fymd4abddwq12wm64hsb5y53w0x-one-click-backup-1.2.2.1.drv' failed to build`

Should I then just wait for this issue to get fixed? Or should I mark Darwin as broken for now?

> Give it a day or so and it should (hopefully) work again, fix has been merged.

Okay! How can I trigger a rebuild after a few days?
