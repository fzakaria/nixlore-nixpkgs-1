From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer: incoming connection (Windows -> NixOS) doesn't work
Date: Mon, 20 Oct 2025 11:56:57 +0000
Message-ID: <404645.c3421764007@nixpkgs.nixlore.dev>
In-Reply-To: <404645@nixpkgs.nixlore.dev>
References: <404645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404645#issuecomment-3421764007
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some interesting bits in the logging:

```
S!! LaunchDesktopProcess: session bus not found, Errorcode=11
...
S   IpcInitConnection::Received_Control_InitIPC: Connecting process: 2995, custom secret used: 0
S!  IpcInitConnectionLinux::GetOsSessionForProcessId: received unknown os session 4294967295 for process 2995!
S!! IpcInitConnection::Received_Control_InitIPC: IPC connection failed, session not found: type = 4 pid = 2995, Errorcode=11
S!  InterProcessNetwork::HandleCommand: Could not send to target because session ID is unknown: CC=1 CT=1
```

not sure which 'session bus' that is, though.
