From: "Granitosaurus" <Granitosaurus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frida-tools: hanging on ios devices
Date: Mon, 14 Jul 2025 12:40:31 +0000
Message-ID: <405535.c3069376615@nixpkgs.nixlore.dev>
In-Reply-To: <405535@nixpkgs.nixlore.dev>
References: <405535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405535#issuecomment-3069376615
X-GitHub-Login: Granitosaurus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this before and the frida-server on ios was usually the issue. Try to ssh to ios and kill frida-server or use terminal on is and `ps aux | grep frida` and `kill` that id.
