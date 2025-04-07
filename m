From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 7.9.0 -> 8.0.0
Date: Mon, 07 Apr 2025 13:58:43 +0000
Message-ID: <396827.r2746943336@nixpkgs.nixlore.dev>
In-Reply-To: <396827@nixpkgs.nixlore.dev>
References: <396827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396827#pullrequestreview-2746943336
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error log still contains old version and `pysdl3 not installed`

error log below:
```
error: builder for '/nix/store/rwm6r3nilyglvr9866d475hfq8gdplqy-tauon-8.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'tauon/theme/Sunken.ttheme'
       > adding 'tauon/theme/Turbo.ttheme'
       > adding 'tauon/theme/Vape.ttheme'
       > adding 'tauon/theme/Wasp.ttheme'
       > adding 'tauon/theme/Charmed/Charmed.tdeco'
       > adding 'tauon/theme/Charmed/Charmed.ttheme'
       > adding 'tauon_music_box-7.9.0.dist-info/LICENSE'
       > adding 'tauon_music_box-7.9.0.dist-info/METADATA'
       > adding 'tauon_music_box-7.9.0.dist-info/NOTICE'
       > adding 'tauon_music_box-7.9.0.dist-info/WHEEL'
       > adding 'tauon_music_box-7.9.0.dist-info/entry_points.txt'
       > adding 'tauon_music_box-7.9.0.dist-info/top_level.txt'
       > adding 'tauon_music_box-7.9.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built tauon_music_box-7.9.0-cp312-cp312-linux_x86_64.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/tauon_music_box-7.9.0...OK
       > Repacking wheel as ./tauon_music_box-7.9.0-cp312-cp312-linux_x86_64.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for tauon_music_box-7.9.0-cp312-cp312-linux_x86_64.whl
       >   - pysdl3 not installed
       For full logs, run 'nix log /nix/store/rwm6r3nilyglvr9866d475hfq8gdplqy-tauon-8.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/04z0ap63i6m9bhyqv3lrb85f57wwy687-review-shell.drv' failed to build
```
