From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] nagstamon: 3.14.0 -> 3.16.2
Date: Sat, 30 Nov 2024 17:27:02 +0000
Message-ID: <360226.r2470992753@nixpkgs.nixlore.dev>
In-Reply-To: <360226@nixpkgs.nixlore.dev>
References: <360226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360226#pullrequestreview-2470992753
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through the changelog (https://github.com/HenriWahl/Nagstamon/releases)

There doesn't seem to be any breaking changes except for the qt6 switch, and some bug fixes. If the program itself had to breaking functionalities, I would say it's okay to backport this.

Since I don't use this, I can't tell if there is a breaking functionality change not mentioned in the release notes. 

(Or just backport this already, qt5 is deprecated anyway)
