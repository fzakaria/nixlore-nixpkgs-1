From: "roman3pm" <roman3pm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Mon, 27 May 2024 22:48:44 +0000
Message-ID: <293296.c2134116918@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2134116918
X-GitHub-Login: roman3pm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have a little project on OpenGL. I used `glfw-wayland` and it worked just fine. But after the GLFW 3.4 update, it refuses to start with a GLFW initialization error. The same error occurred if I tried to use `glfw` (without `-wayland`) from the stable branch. And it worked if I used `glfw-wayland-minecraft`. I have to say that something definitely went wrong with GLFW 3.4 for Wayland users.
