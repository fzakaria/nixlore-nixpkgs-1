From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] GTK applications are Broken on Wayland on Intel (but only for me?)
Date: Fri, 13 Jun 2025 04:15:44 +0000
Message-ID: <416322.c2968971989@nixpkgs.nixlore.dev>
In-Reply-To: <416322@nixpkgs.nixlore.dev>
References: <416322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416322#issuecomment-2968971989
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `GSK_RENDERER=gl` does seem to have fixed it, but what actually caused it to start?

GTK 4.16.0 switching rendering backend to vulkan by default, I suppose.
