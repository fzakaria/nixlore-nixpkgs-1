From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtbase, qt6.qtquick3d
Date: Sat, 17 May 2025 13:11:37 +0000
Message-ID: <407945.c2888385255@nixpkgs.nixlore.dev>
In-Reply-To: <407945@nixpkgs.nixlore.dev>
References: <407945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407945#issuecomment-2888385255
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `NT_GNU_BUILD_ID` that's different. That's surprising because, usually, the `NT_GNU_BUILD_ID` is just a symptom of some other part of the binary being different (and used to determine the `NT_GNU_BUILD_ID`).

Perhaps there's some build step that happens after `NT_GNU_BUILD_ID` is determined and removes whatever was different?
