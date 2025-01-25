From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build on Darwin with sandbox enabled
Date: Sat, 25 Jan 2025 18:43:35 +0000
Message-ID: <320374.c2614062447@nixpkgs.nixlore.dev>
In-Reply-To: <320374@nixpkgs.nixlore.dev>
References: <320374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320374#issuecomment-2614062447
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point about `SystemVersion.plist`, I didn't realize that was already present in the sandbox.

Regarding `.SystemVersionPlatform.plist`, won't Zig read it if the host is running macOS 11 as `SystemVersion.plist` will contain 10.16? I don't think this behavior is tied to the SDK version as Zig is using absolute paths.
