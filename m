From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlauncher: Fails to launch Minecraft 1.20.6: GLFW Failed to detect any supported platform
Date: Sun, 08 Feb 2026 11:49:39 +0000
Message-ID: <319632.c3867052365@nixpkgs.nixlore.dev>
In-Reply-To: <319632@nixpkgs.nixlore.dev>
References: <319632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319632#issuecomment-3867052365
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I narrowed down the issue to the lib `xorg.libX11` not being able to dynamically load.

@anonymalek, how did you figure this out? I have the same error while trying to package another project and autoPatchelfHook doesn't tell me much.
