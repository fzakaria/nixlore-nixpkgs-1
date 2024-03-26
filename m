From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Tue, 26 Mar 2024 11:45:47 +0000
Message-ID: <293296.c2020207577@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2020207577
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also suggest following upstream here and enabling both X11 and Wayland on supported platforms (which is done by default), removing the need for the `glfw-wayland` package; this hasn't been implemented for now though as I wanted to get some feedback.

:+1: IMHO we should follow upstream here. It makes things so much easier for wayland users.
