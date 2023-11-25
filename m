From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: add wayland support
Date: Sat, 25 Nov 2023 08:46:10 +0000
Message-ID: <269798.c1826256692@nixpkgs.nixlore.dev>
In-Reply-To: <269798@nixpkgs.nixlore.dev>
References: <269798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269798#issuecomment-1826256692
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `qt6.qtwayland` to `environment.systemPackages` also solves the issue, while `onedrivegui` is not the only `pyside6` application without `qt6.qtwayland` wrapped.
