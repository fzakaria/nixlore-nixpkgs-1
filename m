From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwax: add missing dependency, unbreak
Date: Fri, 02 May 2025 17:41:33 +0000
Message-ID: <403474.c2847761812@nixpkgs.nixlore.dev>
In-Reply-To: <403474@nixpkgs.nixlore.dev>
References: <403474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403474#issuecomment-2847761812
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/9f84e3af-ecec-4242-a7c1-9dcd58d77efa)

The apps opens but and connect to my `hw0,0` but cant find any playable files on my Downloads folder. The GUI seems to have some kind of rendering issue

Startup logs:
```
External scan '/home/sigmanificient/Downloads/'...
/homeless-shelter/libexec/xwax-scan: No such file or directory
Initialising deck 0 (hw:0,0)...
Building LUT for 20 bit 1000Hz timecode (Serato 2nd Ed., side A)
Lookup table has 65536 hashes to 712000 slots (10 slots per hash, 5818Kb)
Launching realtime thread to handle devices...
Initialising fonts...
Loading font '/nix/store/6plhfhjj7qdzqj3kfzvj329zkjvcrbnq-dejavu-fonts-2.37/share/fonts/truetype//DejaVuSans.ttf', 32pt...
Loading font '/nix/store/6plhfhjj7qdzqj3kfzvj329zkjvcrbnq-dejavu-fonts-2.37/share/fonts/truetype//DejaVuSans.ttf', 20pt...
Loading font '/nix/store/6plhfhjj7qdzqj3kfzvj329zkjvcrbnq-dejavu-fonts-2.37/share/fonts/truetype//DejaVuSans.ttf', 10pt...
Loading font '/nix/store/6plhfhjj7qdzqj3kfzvj329zkjvcrbnq-dejavu-fonts-2.37/share/fonts/truetype//DejaVuSans-Oblique.ttf', 10pt...
Loading font '/nix/store/6plhfhjj7qdzqj3kfzvj329zkjvcrbnq-dejavu-fonts-2.37/share/fonts/truetype//DejaVuSans-Bold.ttf', 14pt...
Loading font '/nix/store/6plhfhjj7qdzqj3kfzvj329zkjvcrbnq-dejavu-fonts-2.37/share/fonts/truetype//DejaVuSansMono-Bold.ttf', 9pt...
Initialising SDL...
error: XDG_RUNTIME_DIR is invalid or not set in the environment.
Launching interface thread...
Scan completed with status 256
Error scanning /home/sigmanificient/Downloads/
New interface size is 960x720.
New interface size is 944x1031.
New interface size is 946x1030.
New interface size is 948x1030.
```
