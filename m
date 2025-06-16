From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Mon, 16 Jun 2025 09:38:48 +0000
Message-ID: <384974.c2975830827@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2975830827
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384974`
Commit: `eca4325de3ff109876d1b408f69a9d84be5648db`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sonarr

  :white_check_mark: 8 packages built:

- radarr
- servarr-ffmpeg
- servarr-ffmpeg.bin
- servarr-ffmpeg.data
- servarr-ffmpeg.dev
- servarr-ffmpeg.doc
- servarr-ffmpeg.lib
- servarr-ffmpeg.man

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- radarr

  :white_check_mark: 8 packages built:

- servarr-ffmpeg
- servarr-ffmpeg.bin
- servarr-ffmpeg.data
- servarr-ffmpeg.dev
- servarr-ffmpeg.doc
- servarr-ffmpeg.lib
- servarr-ffmpeg.man
- sonarr

---

Error logs: `aarch64-linux`

sonarr
<pre>
Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:01.21
yarn run v1.22.22
$ yarn clean
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ rimraf ./_output/UI && rimraf --glob "**/*.js.map"
$ webpack --config ./frontend/build/webpack.config.js --env production
Source Folder: /build/source-patched/frontend/src
Output Folder: /build/source-patched/_output/UI
isProduction: true
isProfiling: false
Browserslist: caniuse-lite is outdated. Please run:
  npx update-browserslist-db@latest
  Why you should do it regularly: https://github.com/browserslist/update-db#readme
error Command failed with signal "SIGKILL".
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---

Error logs: `aarch64-darwin`

radarr
<pre>09:37:39.1 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

should_not_be_valid_if_set_to_windows_folder: windows specific test
NUnit Adapter 4.5.0.0: Test execution complete
=  Bestanden should_switch_to_branch_specified_in_updatepackage [10 ms]
  Bestanden should_throw_if_script_is_not_set [1 ms]
  Bestanden should_throw_if_script_is_null [1 ms]
  Bestanden should_throw_if_script_path_does_not_exist [2 ms]
  Bestanden should_not_be_valid_if_child_of_bin_folder [1 ms]
  Übersprungen should_not_be_valid_if_child_of_windows_folder [< 1 ms]
  Bestanden should_not_be_valid_if_set_to_bin_folder [< 1 ms]
  Übersprungen should_not_be_valid_if_set_to_windows_folder [< 1 ms]

Fehler beim Testlauf.
Gesamtzahl Tests: 3966
     Bestanden: 3931
     Nicht bestanden: 2
    Übersprungen: 33
 Gesamtzeit: 54,3023 Sekunden
=</pre>
