From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Breitbandmessung_3.6.0_=E2=86=92_3.7.0?=
Date: Thu, 10 Oct 2024 20:59:30 +0000
Message-ID: <347696.c2406027857@nixpkgs.nixlore.dev>
In-Reply-To: <347696@nixpkgs.nixlore.dev>
References: <347696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347696#issuecomment-2406027857
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, `breitbandmessung` currently fails to build on `master` because it depends on Electron 29, which has reached its EOL and is now marked as insecure.
