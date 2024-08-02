From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-pipewire-audio-capture: 1.1.3 -> 1.1.5
Date: Fri, 02 Aug 2024 20:16:02 +0000
Message-ID: <328267.c2266083253@nixpkgs.nixlore.dev>
In-Reply-To: <328267@nixpkgs.nixlore.dev>
References: <328267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328267#issuecomment-2266083253
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a result of this commit upstream:
> 
>     * [dimtpap/obs-pipewire-audio-capture@6750b73](https://github.com/dimtpap/obs-pipewire-audio-capture/commit/6750b73bb0ab70548640883b8ba48e01b52b072d)

They are using GNUInstallDirs wrong: https://github.com/dimtpap/obs-pipewire-audio-capture/pull/69
