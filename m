From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: Crash on launch
Date: Sat, 08 Mar 2025 21:50:33 +0000
Message-ID: <388300.c2708500069@nixpkgs.nixlore.dev>
In-Reply-To: <388300@nixpkgs.nixlore.dev>
References: <388300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388300#issuecomment-2708500069
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backtrace is not the most useful unfortunately. Some triage:

- Did it work before on your system?
- Have you recently done a Kernel update or graphics driver update without rebooting (i.e., does rebooting resolve)?
- Wayland or X11? Does it fail for both?
