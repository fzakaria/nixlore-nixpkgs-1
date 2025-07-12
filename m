From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imap-tools: 1.10.0 -> 1.11.0
Date: Sat, 12 Jul 2025 11:11:29 +0000
Message-ID: <422413.c3065079991@nixpkgs.nixlore.dev>
In-Reply-To: <422413@nixpkgs.nixlore.dev>
References: <422413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422413#issuecomment-3065079991
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422413`
Commit: `e588b1af4cc594fce167526c635c76be5fb62e16`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 8 packages built:

- python312Packages.deltachat
- python312Packages.deltachat.dist
- python312Packages.imap-tools
- python312Packages.imap-tools.dist
- python313Packages.deltachat
- python313Packages.deltachat.dist
- python313Packages.imap-tools
- python313Packages.imap-tools.dist

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- python312Packages.deltachat
- python312Packages.deltachat.dist
- python312Packages.imap-tools
- python312Packages.imap-tools.dist
- python313Packages.deltachat
- python313Packages.deltachat.dist
- python313Packages.imap-tools
- python313Packages.imap-tools.dist

---

Error logs: `aarch64-linux`

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/zh_CN/LC_MESSAGES
processing file django.po in /build/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /build/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /build/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /build/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /build/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-2.17.1...OK
Repacking wheel as ./paperless_ngx-2.17.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.17.1-py3-none-any.whl
  - imap-tools~=1.10.0 not satisfied by version 1.11.0</pre>
