From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retrospy: 6.5 -> 6.6
Date: Sun, 08 Sep 2024 02:12:36 +0000
Message-ID: <338143.c2336516259@nixpkgs.nixlore.dev>
In-Reply-To: <338143@nixpkgs.nixlore.dev>
References: <338143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338143#issuecomment-2336516259
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this broke the `RetroSpy` binary (GUI).

This is due to an upstream bug in avalonia (https://github.com/AvaloniaUI/Avalonia/issues/16838), which is discussed quite a bit on #331150.

It should be fixed by that PR.
