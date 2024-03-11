From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: 65 -> 66
Date: Mon, 11 Mar 2024 11:58:43 +0000
Message-ID: <294451.r1927637884@nixpkgs.nixlore.dev>
In-Reply-To: <294451@nixpkgs.nixlore.dev>
References: <294451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294451#pullrequestreview-1927637884
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Vapoursynth seems broken with this update. I tested both vapoursynth-editor and the integration in mpv and neither can start the environment:
```
Failed to initialize VaopurSynth environment!
```
both with and without plugins.
