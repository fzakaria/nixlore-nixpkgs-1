From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Minor fixes to .desktop file
Date: Tue, 20 May 2025 13:26:22 +0000
Message-ID: <408735.c2894408948@nixpkgs.nixlore.dev>
In-Reply-To: <408735@nixpkgs.nixlore.dev>
References: <408735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408735#issuecomment-2894408948
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just read the [documentation](https://github.com/NixOS/nixpkgs/blob/cf33c290c28c375d9539d0afd4d7ba09a444e7a1/doc/build-helpers/trivial-build-helpers.chapter.md?plain=1#L197) to `makeDesktopItem` again, and the `name` field is the filename, while `desktopName` is the file's `Name` attribute. That was a source of confusion for me, now I understand your changes. LGTM.
