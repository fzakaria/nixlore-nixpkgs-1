From: "katanya04" <katanya04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlauncher: Fails to launch Minecraft 1.20.6: GLFW Failed to detect any supported platform
Date: Thu, 22 Jan 2026 20:16:21 +0000
Message-ID: <319632.c3786494704@nixpkgs.nixlore.dev>
In-Reply-To: <319632@nixpkgs.nixlore.dev>
References: <319632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319632#issuecomment-3786494704
X-GitHub-Login: katanya04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't IntelliJ a suite of IDEs? How does this relate to Minecraft?

The Minecraft development plugin Gradle configuration creates a "Launch Minecraft Client" and a "Launch Minecraft Server" tasks, that when run, open Minecraft with the mod you're developing installed. It's a very fast way of testing a mod... But it won't work for me on NixOS it seems, and I don't know why.

(Edit: The current IDE from IntelliJ that I'm talking about is IntelliJ idea community edition)
