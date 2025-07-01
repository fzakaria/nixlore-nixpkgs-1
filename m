From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.6.25 -> 2025.6.30
Date: Tue, 01 Jul 2025 14:45:03 +0000
Message-ID: <421494.c3024354090@nixpkgs.nixlore.dev>
In-Reply-To: <421494@nixpkgs.nixlore.dev>
References: <421494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421494#issuecomment-3024354090
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was too much for the github action. I'm starting it on my server, let me know if it's completely unnecessary.

### `x86_64-linux` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- archivebox
- archivebox.dist
- tartube
- tartube.dist

  :x: 376 packages failed to build:

- adl
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ani-cli
- anime-downloader
- anime-downloader.dist
- backgroundremover
- backgroundremover.dist
- bloomeetunes
- bloomeetunes.debug
- bloomeetunes.pubcache
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- castero
- castero.dist
- celluloid
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing npmInstallHook
mkdir: cannot create directory '/nix/store/7g7rcw4vc4wbzdgncv2m7acrblg71a7y-ytDownloader-3.19.1': No space left on device</pre>

ytmdl
<pre>    ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/__main__.py", line 94, in _main
    installer.install(source, destination, {})
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/_core.py", line 87, in install
    record = destination.write_script(
        name=name,
    ...<2 lines>...
        section=section,
    )
  File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/destinations.py", line 230, in write_script
    entry = self.write_to_fs(
        Scheme("scripts"), script_name, stream, is_executable=True
    )
  File "/nix/store/pyc7xg0bbhhym6751zbfws1j0y3i0wl7-python3.13-installer-0.7.0/lib/python3.13/site-packages/installer/destinations.py", line 171, in write_to_fs
    os.makedirs(parent_folder)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "<frozen os>", line 217, in makedirs
  File "<frozen os>", line 227, in makedirs
OSError: [Errno 28] No space left on device: '/nix/store/cahxh1adkgabbcpp3zq4lq94shmzvfjw-ytmdl-2023.11.26'</pre>

### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :x: 271 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ani-cli
- auto-editor
- auto-editor.dist
- backgroundremover
- backgroundremover.dist
- botamusique
- catt
- catt.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- python313Packages.llama-parse.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- radio-cli
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- szurubooru.server
- szurubooru.server.dist
- tomato-c
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

  :white_check_mark: 2 packages built:

- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
