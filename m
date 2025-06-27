From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ldapdomaindump: drop "future" requirement
Date: Fri, 27 Jun 2025 17:45:03 +0000
Message-ID: <420562.c3013908579@nixpkgs.nixlore.dev>
In-Reply-To: <420562@nixpkgs.nixlore.dev>
References: <420562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420562#issuecomment-3013908579
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420562`

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/15932410951

---
### `x86_64-linux` (sandbox = true)

  :x: 8 packages failed to build:

- breads-ad
- breads-ad.dist
- pre2k
- pre2k.dist
- python312Packages.patator
- python312Packages.patator.dist
- python313Packages.patator
- python313Packages.patator.dist

  :white_check_mark: 75 packages built:

- acltoolkit
- acltoolkit.dist
- adcskiller
- adenum
- adidnsdump
- adidnsdump.dist
- bloodhound-py (python313Packages.bloodhound-py)
- bloodhound-py.dist (python313Packages.bloodhound-py.dist)
- certi
- certi.dist
- certipy (python313Packages.certipy-ad)
- certipy.dist (python313Packages.certipy-ad.dist)
- certsync
- certsync.dist
- coercer
- coercer.dist
- conpass
- conpass.dist
- donpapi
- donpapi.dist
- enum4linux-ng
- enum4linux-ng.dist
- erosmb
- erosmb.dist
- hekatomb
- hekatomb.dist
- keepwn
- keepwn.dist
- kerbrute
- kerbrute.dist
- knowsmore
- knowsmore.dist
- krbjack
- krbjack.dist
- ldapdomaindump (python313Packages.ldapdomaindump)
- ldapdomaindump.dist (python313Packages.ldapdomaindump.dist)
- ldapmonitor
- ntlm-challenger
- polenum
- pysqlrecon
- pysqlrecon.dist
- python312Packages.bloodhound-py
- python312Packages.bloodhound-py.dist
- python312Packages.certipy-ad
- python312Packages.certipy-ad.dist
- python312Packages.dploot
- python312Packages.dploot.dist
- python312Packages.impacket
- python312Packages.impacket.dist
- python312Packages.ldapdomaindump
- python312Packages.ldapdomaindump.dist
- python312Packages.lsassy
- python312Packages.lsassy.dist
- python312Packages.masky
- python312Packages.masky.dist
- python312Packages.pywerview
- python312Packages.pywerview.dist
- python313Packages.dploot
- python313Packages.dploot.dist
- python313Packages.impacket
- python313Packages.impacket.dist
- python313Packages.lsassy
- python313Packages.lsassy.dist
- python313Packages.masky
- python313Packages.masky.dist
- python313Packages.pywerview
- python313Packages.pywerview.dist
- sccmhunter
- sccmhunter.dist
- smbclient-ng
- smbclient-ng.dist
- smbmap
- smbmap.dist
- smbscan
- social-engineer-toolkit

---

Error logs: `x86_64-linux`

breads-ad
<pre>adding 'modules/privesc/backup.py'
adding 'modules/smb/__init__.py'
adding 'modules/smb/get_uac.py'
adding 'modules/smb/share.py'
adding 'ui/__init__.py'
adding 'ui/banner.py'
adding 'breads_ad-1.2.4.dist-info/METADATA'
adding 'breads_ad-1.2.4.dist-info/WHEEL'
adding 'breads_ad-1.2.4.dist-info/entry_points.txt'
adding 'breads_ad-1.2.4.dist-info/top_level.txt'
adding 'breads_ad-1.2.4.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built breads_ad-1.2.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for breads_ad-1.2.4-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

pre2k
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built pre2k-3.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pre2k-3.0...OK
Repacking wheel as ./pre2k-3.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pre2k-3.0-py3-none-any.whl
  - ldap3==2.9.1 not satisfied by version 2.9</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 8 packages failed to build:

- breads-ad
- breads-ad.dist
- pre2k
- pre2k.dist
- python312Packages.patator
- python312Packages.patator.dist
- python313Packages.patator
- python313Packages.patator.dist

  :white_check_mark: 75 packages built:

- acltoolkit
- acltoolkit.dist
- adcskiller
- adenum
- adidnsdump
- adidnsdump.dist
- bloodhound-py (python313Packages.bloodhound-py)
- bloodhound-py.dist (python313Packages.bloodhound-py.dist)
- certi
- certi.dist
- certipy (python313Packages.certipy-ad)
- certipy.dist (python313Packages.certipy-ad.dist)
- certsync
- certsync.dist
- coercer
- coercer.dist
- conpass
- conpass.dist
- donpapi
- donpapi.dist
- enum4linux-ng
- enum4linux-ng.dist
- erosmb
- erosmb.dist
- hekatomb
- hekatomb.dist
- keepwn
- keepwn.dist
- kerbrute
- kerbrute.dist
- knowsmore
- knowsmore.dist
- krbjack
- krbjack.dist
- ldapdomaindump (python313Packages.ldapdomaindump)
- ldapdomaindump.dist (python313Packages.ldapdomaindump.dist)
- ldapmonitor
- ntlm-challenger
- polenum
- pysqlrecon
- pysqlrecon.dist
- python312Packages.bloodhound-py
- python312Packages.bloodhound-py.dist
- python312Packages.certipy-ad
- python312Packages.certipy-ad.dist
- python312Packages.dploot
- python312Packages.dploot.dist
- python312Packages.impacket
- python312Packages.impacket.dist
- python312Packages.ldapdomaindump
- python312Packages.ldapdomaindump.dist
- python312Packages.lsassy
- python312Packages.lsassy.dist
- python312Packages.masky
- python312Packages.masky.dist
- python312Packages.pywerview
- python312Packages.pywerview.dist
- python313Packages.dploot
- python313Packages.dploot.dist
- python313Packages.impacket
- python313Packages.impacket.dist
- python313Packages.lsassy
- python313Packages.lsassy.dist
- python313Packages.masky
- python313Packages.masky.dist
- python313Packages.pywerview
- python313Packages.pywerview.dist
- sccmhunter
- sccmhunter.dist
- smbclient-ng
- smbclient-ng.dist
- smbmap
- smbmap.dist
- smbscan
- social-engineer-toolkit

---

Error logs: `aarch64-linux`

breads-ad
<pre>adding 'modules/privesc/backup.py'
adding 'modules/smb/__init__.py'
adding 'modules/smb/get_uac.py'
adding 'modules/smb/share.py'
adding 'ui/__init__.py'
adding 'ui/banner.py'
adding 'breads_ad-1.2.4.dist-info/METADATA'
adding 'breads_ad-1.2.4.dist-info/WHEEL'
adding 'breads_ad-1.2.4.dist-info/entry_points.txt'
adding 'breads_ad-1.2.4.dist-info/top_level.txt'
adding 'breads_ad-1.2.4.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built breads_ad-1.2.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for breads_ad-1.2.4-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

pre2k
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built pre2k-3.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pre2k-3.0...OK
Repacking wheel as ./pre2k-3.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pre2k-3.0-py3-none-any.whl
  - ldap3==2.9.1 not satisfied by version 2.9</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- breads-ad
- breads-ad.dist
- pre2k
- pre2k.dist
- python312Packages.patator
- python312Packages.patator.dist
- python313Packages.patator
- python313Packages.patator.dist

  :white_check_mark: 71 packages built:

- acltoolkit
- acltoolkit.dist
- adcskiller
- adenum
- adidnsdump
- adidnsdump.dist
- bloodhound-py (python313Packages.bloodhound-py)
- bloodhound-py.dist (python313Packages.bloodhound-py.dist)
- certi
- certi.dist
- certipy (python313Packages.certipy-ad)
- certipy.dist (python313Packages.certipy-ad.dist)
- certsync
- certsync.dist
- coercer
- coercer.dist
- conpass
- conpass.dist
- enum4linux-ng
- enum4linux-ng.dist
- erosmb
- erosmb.dist
- hekatomb
- hekatomb.dist
- keepwn
- keepwn.dist
- kerbrute
- kerbrute.dist
- krbjack
- krbjack.dist
- ldapdomaindump (python313Packages.ldapdomaindump)
- ldapdomaindump.dist (python313Packages.ldapdomaindump.dist)
- ldapmonitor
- ntlm-challenger
- polenum
- pysqlrecon
- pysqlrecon.dist
- python312Packages.bloodhound-py
- python312Packages.bloodhound-py.dist
- python312Packages.certipy-ad
- python312Packages.certipy-ad.dist
- python312Packages.dploot
- python312Packages.dploot.dist
- python312Packages.impacket
- python312Packages.impacket.dist
- python312Packages.ldapdomaindump
- python312Packages.ldapdomaindump.dist
- python312Packages.lsassy
- python312Packages.lsassy.dist
- python312Packages.masky
- python312Packages.masky.dist
- python312Packages.pywerview
- python312Packages.pywerview.dist
- python313Packages.dploot
- python313Packages.dploot.dist
- python313Packages.impacket
- python313Packages.impacket.dist
- python313Packages.lsassy
- python313Packages.lsassy.dist
- python313Packages.masky
- python313Packages.masky.dist
- python313Packages.pywerview
- python313Packages.pywerview.dist
- sccmhunter
- sccmhunter.dist
- smbclient-ng
- smbclient-ng.dist
- smbmap
- smbmap.dist
- smbscan
- social-engineer-toolkit

---

Error logs: `x86_64-darwin`

breads-ad
<pre>adding 'modules/privesc/backup.py'
adding 'modules/smb/__init__.py'
adding 'modules/smb/get_uac.py'
adding 'modules/smb/share.py'
adding 'ui/__init__.py'
adding 'ui/banner.py'
adding 'breads_ad-1.2.4.dist-info/METADATA'
adding 'breads_ad-1.2.4.dist-info/WHEEL'
adding 'breads_ad-1.2.4.dist-info/entry_points.txt'
adding 'breads_ad-1.2.4.dist-info/top_level.txt'
adding 'breads_ad-1.2.4.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built breads_ad-1.2.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for breads_ad-1.2.4-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

pre2k
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built pre2k-3.0-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-pre2k-3.0.drv-0/source/dist /private/tmp/nix-build-pre2k-3.0.drv-0/source
Unpacking to: unpacked/pre2k-3.0...OK
Repacking wheel as ./pre2k-3.0-py3-none-any.whl...OK
/private/tmp/nix-build-pre2k-3.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pre2k-3.0-py3-none-any.whl
  - ldap3==2.9.1 not satisfied by version 2.9</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- breads-ad
- breads-ad.dist
- pre2k
- pre2k.dist

  :white_check_mark: 71 packages built:

- acltoolkit
- acltoolkit.dist
- adcskiller
- adenum
- adidnsdump
- adidnsdump.dist
- bloodhound-py (python313Packages.bloodhound-py)
- bloodhound-py.dist (python313Packages.bloodhound-py.dist)
- certi
- certi.dist
- certipy (python313Packages.certipy-ad)
- certipy.dist (python313Packages.certipy-ad.dist)
- certsync
- certsync.dist
- coercer
- coercer.dist
- conpass
- conpass.dist
- enum4linux-ng
- enum4linux-ng.dist
- erosmb
- erosmb.dist
- hekatomb
- hekatomb.dist
- keepwn
- keepwn.dist
- kerbrute
- kerbrute.dist
- krbjack
- krbjack.dist
- ldapdomaindump (python313Packages.ldapdomaindump)
- ldapdomaindump.dist (python313Packages.ldapdomaindump.dist)
- ldapmonitor
- ntlm-challenger
- polenum
- pysqlrecon
- pysqlrecon.dist
- python312Packages.bloodhound-py
- python312Packages.bloodhound-py.dist
- python312Packages.certipy-ad
- python312Packages.certipy-ad.dist
- python312Packages.dploot
- python312Packages.dploot.dist
- python312Packages.impacket
- python312Packages.impacket.dist
- python312Packages.ldapdomaindump
- python312Packages.ldapdomaindump.dist
- python312Packages.lsassy
- python312Packages.lsassy.dist
- python312Packages.masky
- python312Packages.masky.dist
- python312Packages.pywerview
- python312Packages.pywerview.dist
- python313Packages.dploot
- python313Packages.dploot.dist
- python313Packages.impacket
- python313Packages.impacket.dist
- python313Packages.lsassy
- python313Packages.lsassy.dist
- python313Packages.masky
- python313Packages.masky.dist
- python313Packages.pywerview
- python313Packages.pywerview.dist
- sccmhunter
- sccmhunter.dist
- smbclient-ng
- smbclient-ng.dist
- smbmap
- smbmap.dist
- smbscan
- social-engineer-toolkit

---

Error logs: `aarch64-darwin`

breads-ad
<pre>adding 'modules/privesc/backup.py'
adding 'modules/smb/__init__.py'
adding 'modules/smb/get_uac.py'
adding 'modules/smb/share.py'
adding 'ui/__init__.py'
adding 'ui/banner.py'
adding 'breads_ad-1.2.4.dist-info/METADATA'
adding 'breads_ad-1.2.4.dist-info/WHEEL'
adding 'breads_ad-1.2.4.dist-info/entry_points.txt'
adding 'breads_ad-1.2.4.dist-info/top_level.txt'
adding 'breads_ad-1.2.4.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built breads_ad-1.2.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for breads_ad-1.2.4-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

pre2k
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built pre2k-3.0-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-pre2k-3.0.drv-0/source/dist /private/tmp/nix-build-pre2k-3.0.drv-0/source
Unpacking to: unpacked/pre2k-3.0...OK
Repacking wheel as ./pre2k-3.0-py3-none-any.whl...OK
/private/tmp/nix-build-pre2k-3.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pre2k-3.0-py3-none-any.whl
  - ldap3==2.9.1 not satisfied by version 2.9</pre>
