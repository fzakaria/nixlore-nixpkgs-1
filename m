From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: patch to fix libobs.po on arm64
Date: Sat, 20 Jan 2024 18:12:29 +0000
Message-ID: <275221.c1902213832@nixpkgs.nixlore.dev>
In-Reply-To: <275221@nixpkgs.nixlore.dev>
References: <275221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275221#issuecomment-1902213832
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the Alpine patch does not apply cleanly after rebasing to the new 30.0.2 version (which no longer has a `cmake/external` directory that the second hunk targets). Using the current PR diff still works and OBS 30.0.2 successfully launches and offers the selected plugins.
