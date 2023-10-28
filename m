From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_openrct2_0.4.5_=E2=86=92_0.4.6?=
Date: Sat, 28 Oct 2023 02:14:25 +0000
Message-ID: <263025.c1783666721@nixpkgs.nixlore.dev>
In-Reply-To: <263025@nixpkgs.nixlore.dev>
References: <263025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263025#issuecomment-1783666721
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted this one, and even though all the new title-sequences files are in the same place as the old ones, it fails to load those. And it fails to load the park files from the original games, that reads without any issues in 0.4.5.

- Failure logs: [rct2.log](https://github.com/NixOS/nixpkgs/files/13194185/rct2.log)
Note that object conflict also happens in 0.4.5.

- Bump commit: https://github.com/PedroHLC/nixpkgs/commit/719cbd1a52a5630d681a863d6b13c5aff65be81d

- Suggestions/Enhancements:
  - Use SRI-hash field: https://github.com/PedroHLC/nixpkgs/commit/fa19ac6ee30e177df08a12ecf0075f017f5eb91a
  - Use "srcs" (solves #225894): https://github.com/PedroHLC/nixpkgs/commit/ce4d21859828ca424e1a127efdc48d63b2f6c66f
