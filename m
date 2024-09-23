From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Mon, 23 Sep 2024 13:36:28 +0000
Message-ID: <336069.c2368284332@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2368284332
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me the rendering is still broken w/o webgpu and wezterm just crashes w/wegbpu

Do you have a Nvidia GPU? If so, Wezterm is currently broken with Nvidia using WebGL, which is really bad for us NixOS users as long as rendering is still broken with OpenGL... See https://github.com/wez/wezterm/issues/6050
