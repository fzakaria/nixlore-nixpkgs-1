From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-debian: 0.1.52 -> 1.0.1
Date: Mon, 02 Jun 2025 23:38:27 +0000
Message-ID: <403443.c2932890233@nixpkgs.nixlore.dev>
In-Reply-To: <403443@nixpkgs.nixlore.dev>
References: <403443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403443#issuecomment-2932890233
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403443`
Commit: `8c565143029f9cfdbd8dc08d408f941c3165b931`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- charmcraft
- charmcraft.dist
- tests.testers.testEqualContents.unequalExe

  :white_check_mark: 110 packages built:

- amberol
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dput-ng
- dput-ng.dist
- libayatana-common
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.morph-browser
- lomiri.morph-browser.doc
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- python312Packages.craft-application
- python312Packages.craft-application.dist
- python312Packages.craft-archives
- python312Packages.craft-archives.dist
- python312Packages.python-debian
- python312Packages.python-debian.dist
- reuse (python312Packages.reuse)
- reuse.dist (python312Packages.reuse.dist)
- reuse.doc (python312Packages.reuse.doc)
- reuse.man (python312Packages.reuse.man)
- python313Packages.craft-application
- python313Packages.craft-application.dist
- python313Packages.craft-archives
- python313Packages.craft-archives.dist
- python313Packages.python-debian
- python313Packages.python-debian.dist
- python313Packages.reuse
- python313Packages.reuse.dist
- python313Packages.reuse.doc
- python313Packages.reuse.man
- rockcraft
- rockcraft.dist
- sbomnix
- sbomnix.dist
- snapcraft
- snapcraft.dist
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- ubports-click

---

Error logs: `x86_64-linux`

charmcraft
<pre>    from .base import AppCommand, ExtensibleCommand
/nix/store/22crny4frx4xylmh6wp6vzdxxxh1lzlm-python3.12-craft-application-4.10.0/lib/python3.12/site-packages/craft_application/commands/base.py:29: in <module>
    from craft_application.services import service_factory
/nix/store/22crny4frx4xylmh6wp6vzdxxxh1lzlm-python3.12-craft-application-4.10.0/lib/python3.12/site-packages/craft_application/services/__init__.py:22: in <module>
    from craft_application.services.init import InitService
/nix/store/22crny4frx4xylmh6wp6vzdxxxh1lzlm-python3.12-craft-application-4.10.0/lib/python3.12/site-packages/craft_application/services/init.py:32: in <module>
    from craft_application.git import GitError, GitRepo, is_repo, parse_describe
/nix/store/22crny4frx4xylmh6wp6vzdxxxh1lzlm-python3.12-craft-application-4.10.0/lib/python3.12/site-packages/craft_application/git/__init__.py:27: in <module>
    from ._git_repo import (
/nix/store/22crny4frx4xylmh6wp6vzdxxxh1lzlm-python3.12-craft-application-4.10.0/lib/python3.12/site-packages/craft_application/git/_git_repo.py:43: in <module>
    import pygit2  # type: ignore[import-untyped]
/nix/store/3lcvyldjbw9c6s70cp555qp3pkmqf7aa-python3.12-pygit2-1.18.0/lib/python3.12/site-packages/pygit2/__init__.py:244: in <module>
    settings = Settings()
/nix/store/3lcvyldjbw9c6s70cp555qp3pkmqf7aa-python3.12-pygit2-1.18.0/lib/python3.12/site-packages/pygit2/settings.py:56: in __init__
    self._initialize_tls_certificate_locations()
/nix/store/3lcvyldjbw9c6s70cp555qp3pkmqf7aa-python3.12-pygit2-1.18.0/lib/python3.12/site-packages/pygit2/settings.py:62: in _initialize_tls_certificate_locations
    self.set_ssl_cert_locations(
/nix/store/3lcvyldjbw9c6s70cp555qp3pkmqf7aa-python3.12-pygit2-1.18.0/lib/python3.12/site-packages/pygit2/settings.py:191: in set_ssl_cert_locations
    option(Option.SET_SSL_CERT_LOCATIONS, cert_file, cert_dir)
E   _pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)</pre>

tests.testers.testEqualContents.unequalExe
<pre>testBuildFailure: Expecting non-zero exit from builder and args: '/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash' '-e' '/nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh' '/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh'
original builder: Checking:
original builder: Different file mode bits are not recognized as equal
original builder: expected /nix/store/iz1jfyq1259hxvx60295xrznwq48l5i8-expected and actual /nix/store/iw1l5brkh1y16926dr40c9slhn11rqaq-actual match.
original builder: OK
testBuildFailure: The builder did not fail, but a failure was expected!</pre>
