From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: add glib-networking to fix icon loading
Date: Sat, 05 Apr 2025 16:15:50 +0000
Message-ID: <396363.c2780888129@nixpkgs.nixlore.dev>
In-Reply-To: <396363@nixpkgs.nixlore.dev>
References: <396363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396363#issuecomment-2780888129
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ~/code via ❄  impure (shell) took 4s 
> ❯ gale
> 16:14:39 [INFO] gale v1.5.6 running on linux
> 16:14:39 [INFO] connecting to database at /home/redhawk/.local/share/com.kesomannen.gale/data.sqlite3 (exists: true)
> 16:14:39 [INFO] migrating legacy save data
> 16:14:39 [INFO] switching thunderstore registry to game lethal-company
> 16:14:39 [INFO] no cache file found at /home/redhawk/.local/share/com.kesomannen.gale/lethal-company/thunderstore_cache.json
> 16:14:39 [INFO] fetching packages for lethal-company, write_directly: true
> 16:14:39 [INFO] setup done in 21.565814ms
> 16:14:39 [INFO] telemetry is disabled
> MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
> Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
> 16:14:42 [INFO] fetched 43937 packages for lethal-company in 2.593381527s
> ```

I think this is because my PR has a different mesa version already, nothing to worry about.
