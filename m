From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-electron: fix darwin build
Date: Wed, 29 May 2024 14:04:58 +0000
Message-ID: <313493.c2137501906@nixpkgs.nixlore.dev>
In-Reply-To: <313493@nixpkgs.nixlore.dev>
References: <313493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313493#issuecomment-2137501906
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did my testing on a [MacOS Ventura virtual machine](https://github.com/MatthewCroughan/NixThePlanet), the GUI seemed to work properly, I could join calls, though the VM doesn't pass through audio for some reason, so I cannot say if the audio works or not.

![image](https://github.com/NixOS/nixpkgs/assets/62384384/6ef973d2-959c-4350-aa12-2ac6a23076bd)
