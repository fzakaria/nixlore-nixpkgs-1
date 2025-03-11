From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: OpenXr software refuses to launch/render
Date: Tue, 11 Mar 2025 07:04:32 +0000
Message-ID: <387590.c2712896867@nixpkgs.nixlore.dev>
In-Reply-To: <387590@nixpkgs.nixlore.dev>
References: <387590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387590#issuecomment-2712896867
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other thing I've noticed is that opencomposite is running...

```log
[2025-03-10 08:26:21.397] Config:226	- Checking for app specific config file...
[2025-03-10 08:26:21.397] wini_parse:167	- No config file found at /mnt/misty/games/SteamLibrary/steamapps/common/Balatro/opencomposite.ini
[2025-03-10 08:26:21.399] CheckAppEnabled:59	- [once] Launcher configuration not yet supported on Linux
[2025-03-10 08:26:21.400] VR_InitInternal2:223	- [once] Initializing OpenComposite - revision (unknown-revision)
[2025-03-10 08:26:21.405] CreateOpenXRBackend:139	- Failed to enumerate XR extensions: -13
```

but only ever when I run balatro for me
