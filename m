From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "libreoffice: Add meta.mainProgram"
Date: Tue, 30 Jul 2024 19:24:13 +0000
Message-ID: <331143.r2208502631@nixpkgs.nixlore.dev>
In-Reply-To: <331143@nixpkgs.nixlore.dev>
References: <331143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331143#pullrequestreview-2208502631
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```log
❯  tree /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/bin 
/nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/bin
├── libreoffice -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/bin/soffice
├── sbase -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/sbase
├── scalc -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/scalc
├── sdraw -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/sdraw
├── simpress -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/simpress
├── smath -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/smath
├── soffice -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/soffice
├── swriter -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/swriter
└── unopkg -> /nix/store/81j7799agwv4vq5whpkldzis85pwcyc1-libreoffice-7.6.7.2-wrapped/lib/libreoffice/program/unopkg

1 directory, 9 files
```
I think out of these only `libreoffice` can be considered a `mainProgram`.

It presents options to choose multiple features it provides like Writer, Impress and Calc.

Moreover, when someone does `nix run nixpkgs#libreoffice`, it would not be unexpected to see a screen like this.

![image](https://github.com/user-attachments/assets/a0008f21-df48-44e3-96bc-55556dfe299a)
