From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-gallery-app: 3.1.0 -> 3.1.1
Date: Thu, 29 May 2025 21:51:49 +0000
Message-ID: <407191.c2920668789@nixpkgs.nixlore.dev>
In-Reply-To: <407191@nixpkgs.nixlore.dev>
References: <407191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407191#issuecomment-2920668789
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prodded OfBorg to run the test individually, since the aarch64-linux builder is lacking the resources to run them in parallel…

Checked:
- [x] basic
- [x] format-mp4
  As expected, this is unable to complete on OfBorg. Will put this test onto my "things OfBorg 100% cannot handle" list…
  [ofborg-aarch64-linux.nixosTests.lomiri-gallery-app.format-mp4.log](https://github.com/user-attachments/files/20532224/ofborg-aarch64-linux.nixosTests.lomiri-gallery-app.format-mp4.log)
- [x] format-gif
- [x] format-bmp
- [x] format-jpg
- [x] format-png
