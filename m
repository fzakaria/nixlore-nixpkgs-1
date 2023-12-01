From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Fri, 01 Dec 2023 19:28:46 +0000
Message-ID: <269415.c1836657265@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1836657265
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion of commit history:

1. `libplacebo: 5.264.1 -> 6.338.1`

     Here you can include the change to lib.meson* functions and the libX11 direct usage

3. `libplacebo_5: init at 5.264.1`

    Explain in the body of commit message that it is still needed by some packages.

4. vlc: use libplacebo_5

6. ffmpeg: patch <explain why the patch is needed>
