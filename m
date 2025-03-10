From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: Crash on launch
Date: Mon, 10 Mar 2025 11:20:02 +0000
Message-ID: <388300.c2710249535@nixpkgs.nixlore.dev>
In-Reply-To: <388300@nixpkgs.nixlore.dev>
References: <388300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388300#issuecomment-2710249535
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What GPU do you have and what driver is in-use? What is `glxinfo | grep -i version`? Blender requires OpenGL 4.3+.
