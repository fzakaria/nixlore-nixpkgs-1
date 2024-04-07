From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_openmodelica_1.18.0_=E2=86=92_1.21.2?=
Date: Sun, 07 Apr 2024 08:16:16 +0000
Message-ID: <262245.c2041362952@nixpkgs.nixlore.dev>
In-Reply-To: <262245@nixpkgs.nixlore.dev>
References: <262245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262245#issuecomment-2041362952
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like @balodja one of the maintainers [updated](https://github.com/NixOS/nixpkgs/commit/72d4a1f13d5e078b2779f2f5ebd71ffdedc82458) it way back in 2021.
It has since not been maintained and the latest version as of 7th April 2024 is 1.22.3.
I can have a PR ready but I am hesitant since I have no knowledge on what the [dependencies for the library](https://github.com/NixOS/nixpkgs/blob/ff0dbd94265ac470dda06a657d5fe49de93b4599/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix) are and which versions are required.
