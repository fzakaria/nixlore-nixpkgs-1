From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mihomo-party: init at 1.4.5
Date: Tue, 01 Oct 2024 06:58:01 +0000
Message-ID: <345189.c2384949381@nixpkgs.nixlore.dev>
In-Reply-To: <345189@nixpkgs.nixlore.dev>
References: <345189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345189#issuecomment-2384949381
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some troubles testing the binary. Maybe it just doesn't support my GPU? First error just seems to be that I have misconfigured my file picker.
```
[973551:1001/085449.536140:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[973551:1001/085449.536170:ERROR:select_file_dialog_linux_portal.cc(287)] Failed to read portal version property
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
(node:973551) UnhandledPromiseRejectionWarning: Error: No such file or directory (os error 2)
    at disableSysProxy (/nix/store/m8gfw2004sz4b4az2rmzry91pw9kdqij-mihomo-party-1.4.0/mihomo-party/resources/app.asar/out/main/index.js:1311:14)
    at triggerSysProxy (/nix/store/m8gfw2004sz4b4az2rmzry91pw9kdqij-mihomo-party-1.4.0/mihomo-party/resources/app.asar/out/main/index.js:1255:13)
    at App.<anonymous> (/nix/store/m8gfw2004sz4b4az2rmzry91pw9kdqij-mihomo-party-1.4.0/mihomo-party/resources/app.asar/out/main/index.js:4221:3)
    at App.emit (node:events:519:28)
    at /nix/store/m8gfw2004sz4b4az2rmzry91pw9kdqij-mihomo-party-1.4.0/mihomo-party/resources/app.asar/out/main/index.js:4237:20
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
(Use `mihomo-party --trace-warnings ...` to show where the warning was created)
(node:973551) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 3)
[973551:1001/085507.076378:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=139

┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅
     Sub-Store -- v2.14.385
┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅

[sub-store] INFO: Start migrating...
[sub-store] INFO: Migration complete!
[sub-store] INFO: [BACKEND] :::38324
[973551:1001/085507.078404:ERROR:network_service_instance_impl.cc(608)] Network service crashed, restarting service.
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
```
