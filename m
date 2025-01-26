From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.extra-cmake-modules: fix for strictDeps
Date: Sun, 26 Jan 2025 09:45:08 +0000
Message-ID: <376831.c2614300640@nixpkgs.nixlore.dev>
In-Reply-To: <376831@nixpkgs.nixlore.dev>
References: <376831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376831#issuecomment-2614300640
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this specific to the KF5 version of ECM then? Also, the commit hooks should not be used.

I think it is. At least the KF6 ECM hasn't caused me trouble yet. About the commit hooks, I just added bash to make sure the output is equivalent to the previous `strictDeps = false` output. If you want I could remove them from the output instead.
