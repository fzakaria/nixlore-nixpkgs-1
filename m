From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] jackett: 0.22.1887 -> 0.22.2008
Date: Sat, 14 Jun 2025 14:48:02 +0000
Message-ID: <416702.c2972807094@nixpkgs.nixlore.dev>
In-Reply-To: <416702@nixpkgs.nixlore.dev>
References: <416702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416702#issuecomment-2972807094
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 416702`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/15653135244

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- jackett

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- jackett

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jackett

---

Error logs: `x86_64-darwin`

jackett
<pre>buildPhase completed in 30 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing dotnetCheckHook
=Test run for /private/tmp/nix-build-jackett-0.22.2008.drv-0/source/src/Jackett.Test/bin/Release/net8.0/osx-x64/Jackett.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
System.Net.Sockets.SocketException (13): Permission denied
   at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
   at System.Net.Sockets.Socket.Bind(EndPoint localEP)
   at System.Net.Sockets.TcpListener.Start(Int32 backlog)
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketServer.Start(String endPoint) in /_/src/Microsoft.TestPlatform.CommunicationUtilities/SocketServer.cs:line 65
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestSender.InitializeCommunication() in /_/src/Microsoft.TestPlatform.CommunicationUtilities/TestRequestSender.cs:line 168
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyOperationManager.SetupChannel(IEnumerable`1 sources, String runSettings) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyOperationManager.cs:line 204
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyExecutionManager.InitializeTestRun(TestRunCriteria testRunCriteria, IInternalTestRunEventsHandler eventHandler) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyExecutionManager.cs:line 182

Test Run Aborted.
=</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jackett
