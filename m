From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ldapdomaindump: 0.9.4 -> 0.10.0-unstable-2025-04-06
Date: Fri, 11 Jul 2025 12:10:07 +0000
Message-ID: <418520.c3062055506@nixpkgs.nixlore.dev>
In-Reply-To: <418520@nixpkgs.nixlore.dev>
References: <418520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418520#issuecomment-3062055506
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418520`
Commit: `ed6840a95c30ff189b16fa336125604b4fa3dffd`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- breads-ad
- breads-ad.dist
- certsync
- certsync.dist
- pre2k
- pre2k.dist

  :white_check_mark: 77 packages built:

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
- python312Packages.oracledb
- python312Packages.oracledb.dist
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
- python313Packages.oracledb
- python313Packages.oracledb.dist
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

certsync
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built certsync-0.1.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for certsync-0.1.5-py3-none-any.whl
  - certipy-ad<5.0.0,>=4.4.0 not satisfied by version 5.0.3</pre>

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
