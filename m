From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Feb 2025 09:07:39 +0000
Message-ID: <287923.c2690109112@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2690109112
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will do. So far runs great (imperative config).

That setting looks like a state value than an actual config setting. Ive not seen a place to change that setting.
I imagine when qbittorrent have a migration to run on their local storage they track which migrations to run there. So if the config is readonly it wouldnt be able to update that value & maybe run the migrations every launch?

I might have a scan through the upstream code to check.
