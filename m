From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Sat, 14 Sep 2024 14:58:54 +0000
Message-ID: <341856.c2351021365@nixpkgs.nixlore.dev>
In-Reply-To: <341856@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#issuecomment-2351021365
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When muse-sounds-manager is starting, it prints to console one ERROR among many INFO lines:
```
2024-09-14 14:57:20.8294|ERROR|Muse.Common.Interop.ServiceCore|Unable to determine if linux user has write permission to the downloads directory|System.ComponentModel.Win32Exception (2): An error occurred trying to start process '/usr/bin/bash' with working directory '/home/uj'. No such file or directory
   at System.Diagnostics.Process.ForkAndExecProcess(ProcessStartInfo startInfo, String resolvedFilename, String[] argv, String[] envp, String cwd, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at System.Diagnostics.Process.Start()
   at Muse.Common.Interop.ServiceCore.Init() in /home/runner/work/Muse/Muse/Windows/src/Muse.Common/Interop/ServiceCore.cs:line 441
```
but works anyway without any issues.
