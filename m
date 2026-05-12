From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Tue, 12 May 2026 14:20:04 +0000
Message-ID: <303084.c4431450779@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-4431450779
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, `gapplication launch org.rnd2.cpupower_gui` does not work anyway, because cpupower-gui crashes when launched that way. I don't know what `gapplication` is or why it should be required for launching this program. Can't we simply set `Exec=cpupower-gui`? This works for me.
